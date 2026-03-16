import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../../../database/app_database.dart' as db;
import '../../../../database/daos/recipe_dao.dart';
import '../../domain/entities/nutrition_info.dart' as domain;
import '../../domain/entities/recipe.dart' as domain;
import '../../domain/entities/recipe_ingredient.dart' as domain;
import '../../domain/repositories/recipe_repository.dart';

const _tag = '[ReFeco][Recipe]';

List<String> _parseMealTypes(String raw) {
  try {
    final decoded = jsonDecode(raw);
    if (decoded is List) {
      return decoded.cast<String>();
    }
  } catch (_) {}
  // 이전 단일 문자열 값 처리 (마이그레이션 이전 레거시 데이터)
  if (raw == 'snack') return ['snack'];
  return ['breakfast', 'lunch', 'dinner'];
}

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeDao _recipeDao;

  RecipeRepositoryImpl(this._recipeDao);

  @override
  Stream<List<domain.Recipe>> watchAll() {
    return _recipeDao.watchAll().asyncMap(_bulkLoadDetails);
  }

  @override
  Future<List<domain.Recipe>> getAll() async {
    final recipes = await _recipeDao.getAll();
    return _bulkLoadDetails(recipes);
  }

  /// 필터와 LIMIT/OFFSET을 적용한 레시피 페이지를 반환한다.
  ///
  /// 단 2회 DB 쿼리(재료 벌크 조회 + 영양 벌크 조회)로 처리하므로 N+1 문제 없음.
  @override
  Future<List<domain.Recipe>> getPage({
    required int pageSize,
    required int offset,
    String searchQuery = '',
    String category = 'all',
    String mealType = 'all',
  }) async {
    final recipes = await _recipeDao.getPageFiltered(
      limit: pageSize,
      offset: offset,
      searchQuery: searchQuery,
      category: category,
      mealType: mealType,
    );
    return _bulkLoadDetails(recipes);
  }

  /// 여러 레시피 로우에 대한 상세 정보를 벌크 조회해 도메인 객체로 변환한다.
  ///
  /// 기존 N+1 방식(레시피마다 개별 쿼리)을 단 2회 IN-쿼리로 대체:
  /// 1. 전체 재료 정보 한 번에 조회 → recipeId 기준으로 메모리에서 그룹핑
  /// 2. 전체 영양 정보 한 번에 조회 → recipeId 기준으로 메모리에서 그룹핑
  Future<List<domain.Recipe>> _bulkLoadDetails(
      List<db.RecipesTableData> recipes) async {
    if (recipes.isEmpty) return [];

    final recipeIds = recipes.map((r) => r.id).toList();

    // 2회 쿼리로 전체 데이터 조회
    final allRIs = await _recipeDao.getIngredientsByRecipeIds(recipeIds);
    final allNutritions = await _recipeDao.getNutritionsByRecipeIds(recipeIds);

    // recipeId 기준으로 그룹핑
    final ingsByRecipe = <String, List<RecipeIngredientWithInfo>>{};
    for (final ri in allRIs) {
      ingsByRecipe
          .putIfAbsent(ri.recipeIngredient.recipeId, () => [])
          .add(ri);
    }

    final nutritionByRecipe = <String, db.NutritionInfoTableData>{};
    for (final n in allNutritions) {
      nutritionByRecipe[n.recipeId] = n;
    }

    return recipes.map((r) {
      final details = RecipeWithDetails(
        recipe: r,
        ingredients: ingsByRecipe[r.id] ?? [],
        nutritionInfo: nutritionByRecipe[r.id],
      );
      return _mapWithDetails(details);
    }).toList();
  }

  @override
  Future<domain.Recipe?> getById(String id) async {
    final details = await _recipeDao.getRecipeWithDetails(id);
    if (details == null) return null;
    return _mapWithDetails(details);
  }

  @override
  Future<List<domain.Recipe>> getByMealType(String mealType) async {
    final recipes = await _recipeDao.getByMealType(mealType);
    return Future.wait(recipes.map((r) => _loadDetails(r)));
  }

  @override
  Future<String> addRecipe(domain.Recipe recipe) async {
    try {
      await _recipeDao.insertRecipe(db.RecipesTableCompanion(
        id: Value(recipe.id),
        name: Value(recipe.name),
        description: Value(recipe.description),
        category: Value(recipe.category),
        mealType: Value(jsonEncode(recipe.mealTypes)),
        servings: Value(recipe.servings),
        cookingTimeMinutes: Value(recipe.cookingTimeMinutes),
        instructions: Value(recipe.instructions),
        tags: Value(recipe.tags.toString()),
        isUserCreated: Value(recipe.isUserCreated),
      ));

      for (final ingredient in recipe.ingredients) {
        await _recipeDao.insertRecipeIngredient(
          db.RecipeIngredientsTableCompanion(
            id: Value(ingredient.id),
            recipeId: Value(recipe.id),
            ingredientId: Value(ingredient.ingredientId),
            quantity: Value(ingredient.quantity),
            unit: Value(ingredient.unit),
            isOptional: Value(ingredient.isOptional),
          ),
        );
      }

      // 영양 정보 저장 전략:
      // - 수동 입력값이 있으면 그대로 저장
      // - 유저 생성 레시피는 재료 기반으로 계산해 DB에 영구 저장
      // - 그 외(시드/비유저 레시피)는 저장하지 않음 → 브라우징 시 런타임 계산
      if (recipe.nutritionInfo != null) {
        await _recipeDao.insertNutritionInfo(
            _nutritionToCompanion(recipe.nutritionInfo!));
      } else if (recipe.isUserCreated) {
        await _computeAndSaveNutrition(recipe.id, recipe.servings,
            insert: true);
      }

      debugPrint('$_tag ✓ addRecipe: id=${recipe.id} name="${recipe.name}" '
          'ingredients=${recipe.ingredients.length}');
      return recipe.id;
    } catch (e) {
      debugPrint('$_tag ✗ addRecipe failed: id=${recipe.id} $e');
      rethrow;
    }
  }

  @override
  Future<void> updateRecipe(domain.Recipe recipe) async {
    try {
      await _recipeDao.updateRecipe(db.RecipesTableData(
        id: recipe.id,
        name: recipe.name,
        description: recipe.description,
        category: recipe.category,
        mealType: jsonEncode(recipe.mealTypes),
        servings: recipe.servings,
        cookingTimeMinutes: recipe.cookingTimeMinutes,
        instructions: recipe.instructions,
        tags: recipe.tags.toString(),
        imageUrl: recipe.imageUrl,
        isUserCreated: recipe.isUserCreated,
        createdAt: recipe.createdAt,
      ));

      // 기존 재료 삭제 후 재삽입
      await _recipeDao.deleteIngredientsByRecipeId(recipe.id);
      for (final ingredient in recipe.ingredients) {
        await _recipeDao.insertRecipeIngredient(
          db.RecipeIngredientsTableCompanion(
            id: Value(ingredient.id),
            recipeId: Value(recipe.id),
            ingredientId: Value(ingredient.ingredientId),
            quantity: Value(ingredient.quantity),
            unit: Value(ingredient.unit),
            isOptional: Value(ingredient.isOptional),
          ),
        );
      }

      // 영양 정보 upsert 전략 (addRecipe와 동일 원칙)
      if (recipe.nutritionInfo != null) {
        await _recipeDao
            .upsertNutritionInfo(_nutritionToCompanion(recipe.nutritionInfo!));
      } else if (recipe.isUserCreated) {
        // 재료가 바뀌었을 수 있으므로 재계산 후 upsert
        await _computeAndSaveNutrition(recipe.id, recipe.servings,
            insert: false);
      }

      debugPrint('$_tag ✓ updateRecipe: id=${recipe.id} name="${recipe.name}" '
          'ingredients=${recipe.ingredients.length}');
    } catch (e) {
      debugPrint('$_tag ✗ updateRecipe failed: id=${recipe.id} $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteRecipe(String id) async {
    try {
      await _recipeDao.deleteRecipe(id);
      debugPrint('$_tag ✓ deleteRecipe: id=$id');
    } catch (e) {
      debugPrint('$_tag ✗ deleteRecipe failed: id=$id $e');
      rethrow;
    }
  }

  Future<domain.Recipe> _loadDetails(db.RecipesTableData recipe) async {
    final details = await _recipeDao.getRecipeWithDetails(recipe.id);
    if (details == null) return _mapRecipe(recipe, [], null);
    return _mapWithDetails(details);
  }

  domain.Recipe _mapWithDetails(RecipeWithDetails details) {
    final ingredients = details.ingredients
        .map((ri) => domain.RecipeIngredient(
              id: ri.recipeIngredient.id,
              recipeId: ri.recipeIngredient.recipeId,
              ingredientId: ri.recipeIngredient.ingredientId,
              quantity: ri.recipeIngredient.quantity,
              unit: ri.recipeIngredient.unit,
              isOptional: ri.recipeIngredient.isOptional,
              ingredientName: ri.ingredient.name,
              ingredientCategory: ri.ingredient.category,
            ))
        .toList();

    domain.NutritionInfo? nutrition;
    if (details.nutritionInfo != null) {
      final n = details.nutritionInfo!;
      nutrition = domain.NutritionInfo(
        id: n.id,
        recipeId: n.recipeId,
        calories: n.calories,
        carbohydrates: n.carbohydrates,
        protein: n.protein,
        fat: n.fat,
        fiber: n.fiber,
        sugar: n.sugar,
        saturatedFat: n.saturatedFat,
        transFat: n.transFat,
        cholesterol: n.cholesterol,
        sodium: n.sodium,
        potassium: n.potassium,
        calcium: n.calcium,
        iron: n.iron,
        vitaminA: n.vitaminA,
        vitaminC: n.vitaminC,
        vitaminD: n.vitaminD,
        zinc: n.zinc,
        phosphorus: n.phosphorus,
        folate: n.folate,
        vitaminB12: n.vitaminB12,
      );
    } else {
      // nutrition_info 테이블에 데이터가 없는 경우 (시드 레시피 등)
      // 재료의 100g당 영양소 값에서 1인분 영양소를 자동으로 계산한다.
      nutrition = _computeNutritionFromIngredients(
        details.ingredients,
        details.recipe.servings,
        details.recipe.id,
      );
    }

    return _mapRecipe(details.recipe, ingredients, nutrition);
  }

  /// 레시피 재료 목록과 100g당 영양소로 1인분 영양소를 계산한다.
  ///
  /// - g/ml 환산 가능한 단위 우선, 불가 시 재료의 gramsPerUnit 폴백 사용
  /// - 총 영양소 ÷ [servings] = 1인분 영양소
  /// - 아무 재료도 환산되지 않으면 null 반환
  domain.NutritionInfo? _computeNutritionFromIngredients(
    List<RecipeIngredientWithInfo> rIngredients,
    int servings,
    String recipeId,
  ) {
    double calories = 0, carbs = 0, protein = 0, fat = 0, fiber = 0;
    double sugar = 0, saturatedFat = 0, sodium = 0, potassium = 0;
    double calcium = 0, iron = 0, vitaminC = 0;
    double vitaminA = 0, vitaminD = 0, cholesterol = 0, transFat = 0;
    double zinc = 0, phosphorus = 0, folate = 0, vitaminB12 = 0;
    bool hasData = false;

    for (final ri in rIngredients) {
      final qty = ri.recipeIngredient.quantity;
      final unit = ri.recipeIngredient.unit.trim();
      final ing = ri.ingredient;

      // nutrition 데이터가 전혀 없는 재료는 건너뜀
      if (ing.caloriesPer100g == 0 &&
          ing.proteinPer100g == 0 &&
          ing.carbohydratesPer100g == 0) {
        continue;
      }

      // 단위 → g 환산: 직접 변환 불가 시 재료의 gramsPerUnit 폴백
      final grams = _unitToGrams(qty, unit, ing.gramsPerUnit);
      if (grams == null || grams <= 0) continue;

      final factor = grams / 100.0;
      calories += ing.caloriesPer100g * factor;
      carbs += ing.carbohydratesPer100g * factor;
      protein += ing.proteinPer100g * factor;
      fat += ing.fatPer100g * factor;
      fiber += ing.fiberPer100g * factor;
      sugar += ing.sugarPer100g * factor;
      saturatedFat += ing.saturatedFatPer100g * factor;
      sodium += ing.sodiumPer100g * factor;
      potassium += ing.potassiumPer100g * factor;
      calcium += ing.calciumPer100g * factor;
      iron += ing.ironPer100g * factor;
      vitaminC += ing.vitaminCPer100g * factor;
      vitaminA += ing.vitaminAPer100g * factor;
      vitaminD += ing.vitaminDPer100g * factor;
      cholesterol += ing.cholesterolPer100g * factor;
      transFat += ing.transFatPer100g * factor;
      zinc += ing.zincPer100g * factor;
      phosphorus += ing.phosphorusPer100g * factor;
      folate += ing.folatePer100g * factor;
      vitaminB12 += ing.vitaminB12Per100g * factor;
      hasData = true;
    }

    if (!hasData) return null;

    // 총 영양소를 인분 수로 나눠 1인분 값으로 변환
    final s = servings > 0 ? servings.toDouble() : 1.0;
    return domain.NutritionInfo(
      id: 'computed_$recipeId',
      recipeId: recipeId,
      calories: calories / s,
      carbohydrates: carbs / s,
      protein: protein / s,
      fat: fat / s,
      fiber: fiber / s,
      sugar: sugar / s,
      saturatedFat: saturatedFat / s,
      sodium: sodium / s,
      potassium: potassium / s,
      calcium: calcium / s,
      iron: iron / s,
      vitaminC: vitaminC / s,
      vitaminA: vitaminA / s,
      vitaminD: vitaminD / s,
      cholesterol: cholesterol / s,
      transFat: transFat / s,
      zinc: zinc / s,
      phosphorus: phosphorus / s,
      folate: folate / s,
      vitaminB12: vitaminB12 / s,
    );
  }

  /// 조리 단위 → 그램(g) 근사값 변환.
  ///
  /// 1차: "(NNN그램)" 패턴으로 그램 힌트 추출.
  /// 2차: 단위명 qualifier 제거 후 switch 매핑 (g/ml/큰술 등 고정 단위).
  /// 3차: 개수형 단위 근사값 (팩/봉/캔 등).
  /// 4차: [ingredientGramsPerUnit] 폴백.
  /// 모두 불가능하면 null 반환.
  double? _unitToGrams(double quantity, String unit,
      [double? ingredientGramsPerUnit]) {
    // ── 1차: "(NNN그램)" 힌트 추출 ──────────────────────────────
    final gramHint =
        RegExp(r'\((\d+(?:\.\d+)?)\s*그램\)').firstMatch(unit);
    if (gramHint != null) {
      final hint = double.tryParse(gramHint.group(1)!);
      if (hint != null && hint > 0) return quantity * hint;
    }

    // ── 2차: qualifier 제거 후 switch ─────────────────────────────
    // "g (종이컵 한컵)" → "g", "큰술 (보다적게)" → "큰술"
    final normalizedUnit =
        unit.contains('(') ? unit.substring(0, unit.indexOf('(')).trim() : unit;

    switch (normalizedUnit) {
      // ── 무게 단위 ────────────────────────────────────────────────
      case 'g':
      case 'G':
      case '그램':
        return quantity;
      case 'kg':
      case 'KG':
        return quantity * 1000;
      case 'mg':
        return quantity / 1000;
      // ── 부피 단위 (밀도 ≈ 1g/ml 근사) ───────────────────────────
      case 'ml':
      case 'mL':
      case '㎖':
        return quantity;
      case 'l':
      case 'L':
      case '리터':
        return quantity * 1000;
      case 'cc':
        return quantity;
      // ── 고정 조리 단위 ───────────────────────────────────────────
      case '잔':
        return quantity * 100; // 1잔 ≈ 100ml (요리용 계량, 술·국물류)
      case '큰술':
      case 'T':
      case 'Ts':
        return quantity * 15; // 1큰술 ≈ 15ml
      case '스푼':
      case '숟가락':
      case '숟갈':
        return quantity * 12; // 1숟가락 ≈ 12ml (한국 기준)
      case '작은술':
      case 't':
      case 'ts':
      case '티스푼':
        return quantity * 5; // 1작은술 ≈ 5ml
      case '컵':
      case '종이컵':
        return quantity * 200; // 1컵 ≈ 200ml
      case '공기':
        return quantity * 200; // 1공기 ≈ 200g (밥)
      case '줌':
      case '주먹':
        return quantity > 1 ? quantity * 30 : quantity * 80; // 줌≈30g 주먹≈80g
      case '꼬집':
        return quantity * 0.3; // 1꼬집 ≈ 0.3g
      case '조각':
        // ingredientGramsPerUnit 우선 (버터 조각 등 재료별 차이)
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return quantity * 10; // 기본 1조각 ≈ 10g
      // ── 포기/단/통 (채소 단위) ───────────────────────────────────
      case '포기':
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return quantity * 300; // 1포기 ≈ 300g (청경채·봄동 기준)
      case '단':
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return quantity * 150; // 1단 ≈ 150g
      case '통':
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return quantity * 800; // 1통(양배추) ≈ 800g
      case '송이':
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return quantity * 300; // 1송이(브로콜리) ≈ 300g
      // ── 줄기/뿌리/줄 ─────────────────────────────────────────────
      case '줄기':
      case '뿌리':
      case '줄':
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return quantity * 30; // 1줄기 ≈ 30g
      // ── 포장 단위 ────────────────────────────────────────────────
      case '팩':
      case '패키지':
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return quantity * 200; // 기본 1팩 ≈ 200g
      case '봉':
      case '봉지':
      case '묶음':
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return quantity * 150; // 기본 1봉 ≈ 150g
      case '캔':
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return quantity * 150; // 기본 1캔 ≈ 150g
      case '알':
        // 계란 2알 → gramsPerUnit=60 → 120g
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return quantity * 10; // 기본 1알 ≈ 10g (마늘알 등)
      case '장':
      case '쪽':
      case '대':
      case '마리':
      case '모':
      case '개':
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return null; // 재료별 크기가 달라 gramsPerUnit 없으면 계산 불가
      // ── 회전/횟수 단위 ───────────────────────────────────────────
      case '바퀴':
        return quantity * 5; // 1바퀴(한 바퀴 두름) ≈ 5g
      case '번':
        return quantity * 0.5; // 1번(한 번 뿌림) ≈ 0.5g
      // ── 극소량 표현 ──────────────────────────────────────────────
      case '약간':
      case '솔솔솔':
      case '솔솔':
      case '적당량':
      case '적당히':
      case '조금':
      case '소량':
      case '살짝':
      case '넉넉히':
      case '양껏':
      case '취향껏':
      case '톡':
      case '톡톡':
      case '소소히':
      case '송송':
        return quantity > 0 ? quantity * 2 : 2; // 극소량 ≈ 2g
      // ── 인분 (1회 서빙 분량, 재료별 상이) ───────────────────────
      case '인분':
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return null;
      // ── 기타 ─────────────────────────────────────────────────────
      default:
        if (ingredientGramsPerUnit != null && ingredientGramsPerUnit > 0) {
          return quantity * ingredientGramsPerUnit;
        }
        return null;
    }
  }

  /// [NutritionInfo] → [NutritionInfoTableCompanion] 변환 헬퍼.
  /// addRecipe / updateRecipe 양쪽에서 공통 사용한다.
  db.NutritionInfoTableCompanion _nutritionToCompanion(domain.NutritionInfo n) {
    return db.NutritionInfoTableCompanion(
      id: Value(n.id),
      recipeId: Value(n.recipeId),
      calories: Value(n.calories),
      carbohydrates: Value(n.carbohydrates),
      protein: Value(n.protein),
      fat: Value(n.fat),
      fiber: Value(n.fiber),
      sugar: Value(n.sugar),
      saturatedFat: Value(n.saturatedFat),
      transFat: Value(n.transFat),
      cholesterol: Value(n.cholesterol),
      sodium: Value(n.sodium),
      potassium: Value(n.potassium),
      calcium: Value(n.calcium),
      iron: Value(n.iron),
      vitaminA: Value(n.vitaminA),
      vitaminC: Value(n.vitaminC),
      vitaminD: Value(n.vitaminD),
      zinc: Value(n.zinc),
      phosphorus: Value(n.phosphorus),
      folate: Value(n.folate),
      vitaminB12: Value(n.vitaminB12),
    );
  }

  /// 유저 생성 레시피의 영양소를 재료 데이터로부터 계산해 DB에 저장한다.
  ///
  /// - [insert] == true  → insertNutritionInfo (최초 등록)
  /// - [insert] == false → upsertNutritionInfo (수정, 재료 변경 반영)
  ///
  /// 계산이 불가능한 경우(재료 영양 데이터 없음 등):
  /// - insert: 저장하지 않음
  /// - upsert: 기존 레코드 삭제 (오래된 값 제거)
  Future<void> _computeAndSaveNutrition(
    String recipeId,
    int servings, {
    required bool insert,
  }) async {
    final details = await _recipeDao.getRecipeWithDetails(recipeId);
    if (details == null) return;

    final computed = _computeNutritionFromIngredients(
      details.ingredients,
      servings,
      recipeId,
    );

    if (computed != null) {
      final companion = _nutritionToCompanion(computed);
      if (insert) {
        await _recipeDao.insertNutritionInfo(companion);
      } else {
        await _recipeDao.upsertNutritionInfo(companion);
      }
      debugPrint('$_tag ✓ nutrition saved to DB: recipeId=$recipeId '
          'calories=${computed.calories.toStringAsFixed(1)}');
    } else if (!insert) {
      // 수정 시 계산 불가 → 기존 레코드 제거
      await _recipeDao.deleteNutritionByRecipeId(recipeId);
      debugPrint('$_tag ⚠ nutrition cleared (no computable ingredients): '
          'recipeId=$recipeId');
    }
  }

  domain.Recipe _mapRecipe(
    db.RecipesTableData r,
    List<domain.RecipeIngredient> ingredients,
    domain.NutritionInfo? nutrition,
  ) {
    // tags 파싱 (단순 처리)
    List<String> tags = [];
    try {
      final raw = r.tags.replaceAll('[', '').replaceAll(']', '').trim();
      if (raw.isNotEmpty) {
        tags = raw.split(',').map((s) => s.trim()).toList();
      }
    } catch (_) {}

    return domain.Recipe(
      id: r.id,
      name: r.name,
      description: r.description,
      category: r.category,
      mealTypes: _parseMealTypes(r.mealType),
      servings: r.servings,
      cookingTimeMinutes: r.cookingTimeMinutes,
      instructions: r.instructions,
      tags: tags,
      imageUrl: r.imageUrl,
      isUserCreated: r.isUserCreated,
      createdAt: r.createdAt,
      ingredients: ingredients,
      nutritionInfo: nutrition,
    );
  }
}
