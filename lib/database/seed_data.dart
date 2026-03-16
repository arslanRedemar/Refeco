import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import 'app_database.dart';

// ─────────────────────────────────────────────
// 개발/테스트용 더미 데이터 시딩
// ─────────────────────────────────────────────

/// 테스트 계정 + 냉장고 샘플 데이터를 생성한다.
/// 이미 데이터가 있으면 각 항목을 스킵한다.
///
/// 테스트 계정: test@test.com / 123123123
Future<void> seedDevData(AppDatabase db) async {
  await _seedTestAccount(db);
  await _seedTestHealthProfile(db);
  await _seedTestFridgeItems(db);
  await _seedTestLeftovers(db);
}

String _sha256Hash(String input) {
  final bytes = utf8.encode(input);
  return sha256.convert(bytes).toString();
}

Future<void> _seedTestAccount(AppDatabase db) async {
  const testEmail = 'test@test.com';
  final existing = await db.userDao.findByEmail(testEmail);
  if (existing != null) return;

  await db.userDao.insertUser(
    UsersTableCompanion.insert(
      id: 'dev-test-user-0001',
      email: testEmail,
      passwordHash: _sha256Hash('123123123'),
      name: '테스트 계정',
      createdAt: Value(DateTime(2024, 1, 1)),
    ),
  );
}

Future<void> _seedTestHealthProfile(AppDatabase db) async {
  const profileId = 'dev-test-profile-0001';
  final existing = await db.healthProfileDao.getProfileById(profileId);
  if (existing != null) return;

  await db.healthProfileDao.insertProfile(
    HealthProfilesTableCompanion.insert(
      id: profileId,
      name: '테스트 계정',
      age: const Value(30),
      gender: const Value('male'),
      weightKg: const Value(70.0),
      heightCm: const Value(175.0),
      activityLevel: const Value('moderate'),
      healthConditions: const Value('[]'),
      dietaryPreferences: const Value('[]'),
      allergies: const Value('[]'),
      isActive: const Value(true),
    ),
  );
}

Future<void> _seedTestFridgeItems(AppDatabase db) async {
  final existing = await db.fridgeDao.getAllItems();
  if (existing.isNotEmpty) return;

  final allIngredients = await db.ingredientDao.getAll();
  final nameToId = <String, String>{
    for (final i in allIngredients) i.name: i.id,
  };

  final now = DateTime.now();

  // (재료명, 수량, 단위, 유통기한까지 일수, 보관 위치)
  const targets = [
    ('계란', 10.0, '개', 14, 'refrigerator'),
    ('돼지고기', 400.0, 'g', 4, 'refrigerator'),
    ('닭가슴살', 300.0, 'g', 3, 'refrigerator'),
    ('배추', 1.0, '개', 10, 'refrigerator'),
    ('두부', 1.0, '개', 5, 'refrigerator'),
    ('양파', 3.0, '개', 20, 'room_temp'),
    ('당근', 2.0, '개', 14, 'refrigerator'),
    ('우유', 1000.0, 'ml', 6, 'refrigerator'),
    ('대파', 1.0, '묶음', 7, 'refrigerator'),
    ('마늘', 150.0, 'g', 30, 'refrigerator'),
    ('간장', 500.0, 'ml', 365, 'room_temp'),
    ('된장', 500.0, 'g', 180, 'room_temp'),
    ('고추장', 500.0, 'g', 180, 'room_temp'),
    ('참기름', 200.0, 'ml', 365, 'room_temp'),
    ('고등어', 2.0, '마리', 2, 'refrigerator'),
    ('김치', 1.0, 'kg', 60, 'refrigerator'),
    ('쌀', 5.0, 'kg', 180, 'room_temp'),
    ('감자', 4.0, '개', 14, 'room_temp'),
    ('애호박', 1.0, '개', 7, 'refrigerator'),
    ('버섯', 200.0, 'g', 5, 'refrigerator'),
  ];

  for (final (name, qty, unit, daysUntilExpiry, storage) in targets) {
    final ingredientId = nameToId[name];
    if (ingredientId == null) continue; // 해당 재료 없으면 스킵

    final expiry = now.add(Duration(days: daysUntilExpiry));
    await db.fridgeDao.insertItem(
      FridgeItemsTableCompanion(
        id: Value('seed_fridge_${name.hashCode.abs()}'),
        ingredientId: Value(ingredientId),
        quantity: Value(qty),
        unit: Value(unit),
        expirationDate: Value(expiry),
        storageLocation: Value(storage),
        addedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }
}

Future<void> _seedTestLeftovers(AppDatabase db) async {
  final now = DateTime.now();
  const uuid = Uuid();

  // seedDatabase 이후 호출되므로 레시피가 이미 존재함.
  final allRecipes = await db.recipeDao.getAll();

  // 레시피 이름에 keyword가 포함된 첫 번째 레시피의 ID를 반환. 없으면 null.
  String? findRecipeId(String keyword) {
    for (final r in allRecipes) {
      if (r.name.contains(keyword)) return r.id;
    }
    return null;
  }

  // (이름, 수량, 단위, 유통기한까지 일수, 보관위치, 레시피 검색 키워드)
  // 키워드는 recipes.json 레시피 title 내 실제 포함 문자열로 정확히 지정.
  const seedList = [
    // 반찬류
    ('계란말이',    3.0, '조각', 2, 'refrigerator', '계란말이'),       // "계란말이"
    ('시금치나물',  1.0, '인분', 2, 'refrigerator', '시금치나물'),    // "시금치나물"
    ('감자조림',    1.5, '인분', 4, 'refrigerator', '감자조림'),      // "감자조림"
    ('콩나물무침',  1.0, '인분', 2, 'refrigerator', '콩나물무침'),    // "콩나물무침"
    ('달걀찜',      1.0, '인분', 1, 'refrigerator', '달걀찜'),        // "달걀찜"
    ('숙주나물무침',1.0, '인분', 2, 'refrigerator', '숙주나물무침'), // "숙주나물무침"
    ('메추리알조림',1.0, '인분', 5, 'refrigerator', '메추리알조림'), // "메추리알조림"
    // 주요리 남은 것
    ('제육볶음',    2.0, '인분', 3, 'refrigerator', '제육볶음'),      // "대패 제육볶음"
    ('어묵볶음',    1.5, '인분', 3, 'refrigerator', '어묵볶음'),      // "매운 어묵볶음"
    ('스팸감자볶음',1.0, '인분', 3, 'refrigerator', '스팸감자볶음'), // "스팸감자볶음"
  ];
  final seedNames = {for (final s in seedList) s.$1};

  final existing = await db.fridgeLeftoverDao.getAll();

  // ── Step 1: linkedRecipeId가 없는 기존 항목을 이름 기반으로 복구 ──────────
  for (final lo in existing) {
    if (lo.linkedRecipeId != null) continue;
    // seedList 키워드 중 이름이 포함된 것으로 매칭
    final matched = seedList.where((s) => lo.name.contains(s.$6) || s.$6.contains(lo.name)).firstOrNull;
    final recipeId = matched != null
        ? findRecipeId(matched.$6)
        : findRecipeId(lo.name); // 직접 이름으로 fallback
    if (recipeId != null) {
      await db.fridgeLeftoverDao.patchLinkedRecipeId(lo.id, recipeId);
    }
  }

  // ── Step 2: 시드 목록의 이름과 일치하는 항목이 없으면 신규 삽입 ─────────
  final existingNames = {for (final lo in existing) lo.name};
  final missingSeeds = seedList.where((s) => !existingNames.contains(s.$1));

  for (final (name, qty, unit, daysUntilExpiry, storage, keyword) in missingSeeds) {
    final recipeId = findRecipeId(keyword);
    await db.fridgeLeftoverDao.insert(
      FridgeLeftoversTableCompanion(
        id: Value(uuid.v4()),
        name: Value(name),
        quantity: Value(qty),
        unit: Value(unit),
        expirationDate: Value(now.add(Duration(days: daysUntilExpiry))),
        storageLocation: Value(storage),
        linkedRecipeId: Value(recipeId),
        addedAt: Value(now),
        updatedAt: Value(now),
      ),
    );
  }

  // ── Step 3: 더 이상 유효하지 않은 옛 시드 항목(seedNames 밖) 정리 ────────
  // 단, 직접 추가한 항목(seedNames 에 없는 것)은 보존한다.
  // 구식 기본 시드 이름(밥, 김치찌개, 된장국, 불고기)만 삭제.
  const obsoleteNames = {'밥', '김치찌개', '된장국', '불고기'};
  for (final lo in existing) {
    if (obsoleteNames.contains(lo.name) && !seedNames.contains(lo.name)) {
      await db.fridgeLeftoverDao.deleteById(lo.id);
    }
  }
}

// ─────────────────────────────────────────────
// 마스터 시드 (기존)
// ─────────────────────────────────────────────

/// 앱 첫 실행 시 assets/data/*.json의 실제 레시피·재료 데이터를 DB에 삽입한다.
/// 재료는 항상 upsert(최신 영양소·gramsPerUnit 반영), 레시피는 비어있을 때만 삽입.
Future<void> seedDatabase(AppDatabase db) async {
  // 재료는 항상 upsert — gramsPerUnit/신규 영양소 업데이트 적용
  await _seedIngredients(db);

  // 레시피는 최초 한 번만 (insertOrIgnore로 중복 방지)
  final recipesEmpty = (await db.recipeDao.getAll()).isEmpty;
  if (recipesEmpty) {
    await _seedRecipes(db);
  }

  // 마스터 데이터 시딩 (각자 독립적으로 스킵 가능)
  await _seedDiseases(db);
  await _seedAllergens(db);
  await _seedDietaryPreferences(db);
  await _seedReferenceData(db);
}

// ─────────────────────────────────────────────
// 1. 재료 시드
// ─────────────────────────────────────────────

Future<void> _seedIngredients(AppDatabase db) async {
  final jsonStr =
      await rootBundle.loadString('assets/data/ingredients.json');
  final List<dynamic> data = json.decode(jsonStr);

  final companions = data.map((item) {
    final n = (item['nutrition'] as Map<String, dynamic>?) ?? {};
    // gramsPerUnit 은 객체(Map) 또는 숫자(레거시) 형태일 수 있다.
    // 객체 형태: {"개": 60, "g": 1} — 가장 유용한 단위 값을 추출한다.
    //   - defaultUnit이 계량 단위(g/ml/kg/l)가 아닌 경우: defaultUnit 값 사용
    //   - defaultUnit이 계량 단위인 경우: alternativeUnits 중 첫 번째 비계량 단위 값 사용
    //   - 비계량 단위가 없으면 null (static 폴백 사용)
    // 숫자 형태(레거시): 그대로 사용한다.
    const metricUnits = {'g', 'ml', 'kg', 'l', 'cc', '리터', 'L', 'mL'};
    final String defaultUnit = item['defaultUnit'] as String? ?? 'g';
    double? gramsPerUnit;
    final rawGpu = item['gramsPerUnit'];
    if (rawGpu is Map) {
      final gpuMap = rawGpu as Map<String, dynamic>;
      if (!metricUnits.contains(defaultUnit)) {
        // 비계량 defaultUnit: 해당 값 직접 사용 (예: "개"→60, "쪽"→5)
        final val = gpuMap[defaultUnit];
        gramsPerUnit = val != null ? (val as num).toDouble() : null;
      } else {
        // 계량 defaultUnit(g/ml 등): alternativeUnits 중 첫 비계량 단위 값 사용
        final altUnits = (item['alternativeUnits'] as List<dynamic>?)
                ?.cast<String>() ??
            [];
        final nonMetricAlt =
            altUnits.where((u) => !metricUnits.contains(u)).firstOrNull;
        if (nonMetricAlt != null) {
          final val = gpuMap[nonMetricAlt];
          gramsPerUnit = val != null ? (val as num).toDouble() : null;
        }
        // else: 비계량 alternativeUnit 없으면 null (static 폴백 사용)
      }
    } else if (rawGpu is num) {
      gramsPerUnit = rawGpu.toDouble();
    }
    return IngredientsTableCompanion(
      id: Value(item['id'] as String),
      name: Value(item['name'] as String),
      category: Value(_mapIngredientCategory(item['category'] as String)),
      unit: Value(item['defaultUnit'] as String),
      caloriesPer100g: Value(_toDouble(n['caloriesPer100g'])),
      carbohydratesPer100g: Value(_toDouble(n['carbohydratesPer100g'])),
      proteinPer100g: Value(_toDouble(n['proteinPer100g'])),
      fatPer100g: Value(_toDouble(n['fatPer100g'])),
      fiberPer100g: Value(_toDouble(n['fiberPer100g'])),
      sodiumPer100g: Value(_toDouble(n['sodiumPer100g'])),
      sugarPer100g: Value(_toDouble(n['sugarPer100g'])),
      saturatedFatPer100g: Value(_toDouble(n['saturatedFatPer100g'])),
      calciumPer100g: Value(_toDouble(n['calciumPer100g'])),
      ironPer100g: Value(_toDouble(n['ironPer100g'])),
      potassiumPer100g: Value(_toDouble(n['potassiumPer100g'])),
      vitaminCPer100g: Value(_toDouble(n['vitaminCPer100g'])),
      vitaminAPer100g: Value(_toDouble(n['vitaminAPer100g'])),
      vitaminDPer100g: Value(_toDouble(n['vitaminDPer100g'])),
      cholesterolPer100g: Value(_toDouble(n['cholesterolPer100g'])),
      transFatPer100g: Value(_toDouble(n['transFatPer100g'])),
      zincPer100g: Value(_toDouble(n['zincPer100g'])),
      phosphorusPer100g: Value(_toDouble(n['phosphorusPer100g'])),
      folatePer100g: Value(_toDouble(n['folatePer100g'])),
      vitaminB12Per100g: Value(_toDouble(n['vitaminB12Per100g'])),
      gramsPerUnit: Value(gramsPerUnit),
    );
  }).toList();

  await db.ingredientDao.upsertAll(companions);
}

// ─────────────────────────────────────────────
// 2. 레시피 시드
// ─────────────────────────────────────────────

Future<void> _seedRecipes(AppDatabase db) async {
  final jsonStr =
      await rootBundle.loadString('assets/data/recipes.json');
  final List<dynamic> data = json.decode(jsonStr);

  // 재료 이름 → ingredient ID / defaultUnit 룩업 테이블
  final allIngredients = await db.ingredientDao.getAll();
  final nameToId = <String, String>{
    for (final i in allIngredients) i.name: i.id,
  };
  // 재료 이름 → defaultUnit (단위 폴백용)
  final nameToUnit = <String, String>{
    for (final i in allIngredients) i.name: i.unit,
  };

  // 모든 컴패니언을 메모리에 수집한 뒤 배치 삽입 (개별 await 제거)
  final recipeCompanions = <RecipesTableCompanion>[];
  final ingCompanions = <RecipeIngredientsTableCompanion>[];
  final autoIngredients = <IngredientsTableCompanion>[];

  for (final item in data) {
    final recipeId = item['id'] as String;
    final tags = (item['tags'] as List<dynamic>).cast<String>();
    final steps = item['steps'] as List<dynamic>;
    final rawIngredients = item['ingredients'] as List<dynamic>;

    recipeCompanions.add(RecipesTableCompanion(
      id: Value(recipeId),
      name: Value(item['title'] as String),
      description: const Value(''),
      category: Value(_mapRecipeCategory(item['category'] as String)),
      mealType: Value(_inferMealTypes(tags)),
      servings: Value(item['servings'] as int),
      cookingTimeMinutes:
          Value(_parseCookingTime(item['cookingTime'] as String)),
      instructions: Value(_buildInstructions(steps)),
      tags: Value(json.encode(tags)),
      isUserCreated: const Value(false),
    ));

    for (int i = 0; i < rawIngredients.length; i++) {
      final ing = rawIngredients[i] as Map<String, dynamic>;
      final ingName = ing['name'] as String;
      final amount = ing['amount'] as String;

      // JSON에 없는 재료는 '기타' 카테고리로 자동 생성 (배치에 추가)
      if (!nameToId.containsKey(ingName)) {
        final newId = 'auto_${ingName.hashCode.abs()}';
        final (_, unit) = _parseAmount(amount);
        autoIngredients.add(IngredientsTableCompanion(
          id: Value(newId),
          name: Value(ingName),
          category: const Value('기타'),
          unit: Value(unit.isEmpty ? '개' : unit),
        ));
        nameToId[ingName] = newId;
      }

      final ingredientId = nameToId[ingName]!;
      final (quantity, parsedUnit) = _parseAmount(amount);

      // 파싱 단위가 기본 폴백 '개'이고 재료의 defaultUnit이 다르면 defaultUnit 사용
      // 예) 간장 "2" → (2.0, "개") → 간장 defaultUnit이 "ml"이면 "ml"로 교정
      String effectiveUnit = parsedUnit.isEmpty ? '개' : parsedUnit;
      if (effectiveUnit == '개') {
        final dbUnit = nameToUnit[ingName];
        if (dbUnit != null && dbUnit.isNotEmpty && dbUnit != '개') {
          effectiveUnit = dbUnit;
        }
      }

      ingCompanions.add(RecipeIngredientsTableCompanion(
        id: Value('${recipeId}_ing_$i'),
        recipeId: Value(recipeId),
        ingredientId: Value(ingredientId),
        quantity: Value(quantity),
        unit: Value(effectiveUnit),
        isOptional: const Value(false),
      ));
    }
  }

  // 3회 배치 삽입으로 완료 (기존: ~3850회 개별 await 삽입)
  if (autoIngredients.isNotEmpty) {
    await db.ingredientDao.insertAll(autoIngredients);
  }
  await db.recipeDao.insertAll(recipeCompanions);
  await db.recipeDao.insertAllIngredients(ingCompanions);
}

// ─────────────────────────────────────────────
// 매핑 / 파싱 헬퍼
// ─────────────────────────────────────────────

/// ingredients.json category → DB 내부 category 값
String _mapIngredientCategory(String category) {
  switch (category) {
    case '육류':
      return '육류';
    case '채소':
      return '채소';
    case '해산물':
    case '어류/해산물':
    case '해조류':
      return '해산물';
    case '두부/콩류':
      return '콩류';
    case '가공식품':
      return '가공식품';
    case '양념':
    case '소스/조미료':
    case '오일/기름':
    case '기름/지방':
    case '감미료':
    case '향신료':
      return '조미료';
    case '유제품/계란':
      return '유제품';
    case '곡류/면류':
    case '곡류':
      return '곡물';
    case '발효식품':
      return '발효식품';
    case '버섯류':
      return '채소';
    case '견과류/씨앗':
    case '견과류':
      return '견과류';
    case '과일':
    case '과일류':
      return '과일';
    case '채소류':
      return '채소';
    case '면류':
      return '곡물';
    case '조미료':
    case '양념/소스':
      return '조미료';
    default:
      return '기타';
  }
}

/// recipes.json category → DB category (한식/양식/중식/일식/기타)
String _mapRecipeCategory(String category) {
  switch (category) {
    case '국/탕':
    case '찌개':
    case '덮밥':
    case '반찬':
    case '볶음':
      return '한식';
    case '파스타':
      return '양식';
    default:
      return '기타';
  }
}

/// 태그 목록으로 식사 유형 추론 (JSON 배열로 반환)
/// 간식 태그가 있으면 ['snack']만, 그 외 한식 가정식은 ['breakfast','lunch','dinner']
String _inferMealTypes(List<String> tags) {
  for (final tag in tags) {
    if (tag.contains('간식') || tag.contains('snack')) {
      return jsonEncode(['snack']);
    }
  }
  return jsonEncode(['breakfast', 'lunch', 'dinner']);
}

/// "10분 이내" → 10 / "30분 이내" → 30
int _parseCookingTime(String cookingTime) {
  final match = RegExp(r'(\d+)').firstMatch(cookingTime);
  return int.tryParse(match?.group(1) ?? '30') ?? 30;
}

/// steps 리스트 → "1. ...\n2. ..." 문자열
String _buildInstructions(List<dynamic> steps) {
  return steps.map((s) {
    final order = s['order'];
    final desc = s['description'];
    return '$order. $desc';
  }).join('\n');
}

/// 양(문자열) → (quantity, unit)
/// 예) "2큰술"       → (2.0, "큰술")
///     "1/4개"       → (0.25, "개")
///     "5~6개"       → (5.0, "개")
///     "약간"        → (0.0, "약간")
///     "소시지 135g" → (135.0, "g")   ← 내장 그램 추출
///     "1+1/2큰술"   → (1.5, "큰술") ← 혼합 분수
///     "1-1.5T"      → (1.0, "T")    ← 하이픈 범위
///     "톡톡 2꼬집"  → (2.0, "꼬집") ← 텍스트 접두사 제거
(double, String) _parseAmount(String amount) {
  final trimmed = amount.trim();

  // ① "(선택)" 등 괄호 전용 → 0 + 약간
  if (RegExp(r'^\(.*\)$').hasMatch(trimmed)) {
    return (0.0, '약간');
  }

  // ② 내장 그램: "소시지 135g", "앞다리살 250g" → (NNN, "g")
  final gramEmbed = RegExp(r'(\d+(?:\.\d+)?)\s*g\b').firstMatch(trimmed);
  if (gramEmbed != null) {
    final g = double.tryParse(gramEmbed.group(1)!) ?? 0.0;
    if (g > 0) return (g, 'g');
  }

  // ③ 순수 한글 텍스트 (약간, 적당량, 솔솔솔 등)
  if (RegExp(r'^[가-힣]+$').hasMatch(trimmed)) {
    return (0.0, trimmed == '솔솔솔' ? '약간' : trimmed);
  }

  // ④ 텍스트 접두사 제거: "톡톡 2꼬집", "소시지 3~4개", "작은거 1봉"
  //    한글·영문 접두사 뒤에 숫자가 오는 형태
  final textPrefixMatch = RegExp(r'^[^0-9]+').firstMatch(trimmed);
  final parseTarget = (textPrefixMatch != null &&
          textPrefixMatch.end < trimmed.length)
      ? trimmed.substring(textPrefixMatch.end).trim()
      : trimmed;

  // ⑤ 혼합 분수: "1+1/2큰술" → (1.5, "큰술")
  final mixedFrac =
      RegExp(r'^(\d+)\+(\d+)/(\d+)\s*(.*)$').firstMatch(parseTarget);
  if (mixedFrac != null) {
    final whole = int.parse(mixedFrac.group(1)!);
    final n = int.parse(mixedFrac.group(2)!);
    final d = int.parse(mixedFrac.group(3)!);
    final unit = mixedFrac.group(4)!.trim();
    return (whole + n / d, unit.isEmpty ? '개' : unit);
  }

  // ⑥ 틸드 범위: "5~6개", "1~2꼬집" → 하한값 사용
  final tildeRange =
      RegExp(r'^([\d.]+)~[\d.]+\s*(.*)$').firstMatch(parseTarget);
  if (tildeRange != null) {
    final qty = double.tryParse(tildeRange.group(1)!) ?? 0.0;
    final unit = tildeRange.group(2)!.trim();
    return (qty, unit.isEmpty ? '개' : unit);
  }

  // ⑦ 하이픈 범위: "1-1.5T", "2-3줌" → 하한값 사용
  final hyphenRange =
      RegExp(r'^([\d.]+)-([\d.]+)\s*(.*)$').firstMatch(parseTarget);
  if (hyphenRange != null) {
    final qty = double.tryParse(hyphenRange.group(1)!) ?? 0.0;
    final unit = hyphenRange.group(3)!.trim();
    return (qty, unit.isEmpty ? '개' : unit);
  }

  // ⑧ 분수: "1/4개", "2/3큰술"
  final fraction =
      RegExp(r'^(\d+)/(\d+)\s*(.*)$').firstMatch(parseTarget);
  if (fraction != null) {
    final n = int.parse(fraction.group(1)!);
    final d = int.parse(fraction.group(2)!);
    final unit = fraction.group(3)!.trim();
    return (n / d, unit.isEmpty ? '개' : unit);
  }

  // ⑨ 숫자 + 단위: "2큰술", "500ml"
  final numUnit = RegExp(r'^([\d.]+)\s*(.*)$').firstMatch(parseTarget);
  if (numUnit != null) {
    final qty = double.tryParse(numUnit.group(1)!) ?? 0.0;
    final unit = numUnit.group(2)!.trim();
    return (qty, unit.isEmpty ? '개' : unit);
  }

  return (0.0, trimmed.isEmpty ? '개' : trimmed);
}

/// JSON 숫자 값을 double로 안전하게 변환
double _toDouble(dynamic v) {
  if (v == null) return 0.0;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  return double.tryParse(v.toString()) ?? 0.0;
}

// ─────────────────────────────────────────────
// 3. 질환 시드
// ─────────────────────────────────────────────

Future<void> _seedDiseases(AppDatabase db) async {
  final existing = await db.diseasesDao.getAll();
  if (existing.isNotEmpty) return;

  // nameKo → key 매핑 (JSON disease 필드 → DB key)
  const keyMap = <String, String>{
    '당뇨병': 'diabetes',
    '비만': 'obesity',
    '심혈관질환': 'cardiovascular',
    '소화기질환': 'digestive',
    '신장질환': 'kidney_disease',
    '신경계질환': 'neurological',
    '골다공증': 'osteoporosis',
    '변비': 'constipation',
    '빈혈': 'anemia',
    '요로결석': 'urolithiasis',
    '통풍': 'gout',
    '영양불량': 'malnutrition',
    '항암치료': 'chemo_therapy',
    '방사선치료': 'radiation_therapy',
    '위암': 'stomach_cancer',
    '대장암': 'colon_cancer',
    '간암': 'liver_cancer',
    '유방암': 'breast_cancer',
    '폐암': 'lung_cancer',
    '식도암': 'esophageal_cancer',
    '췌장암': 'pancreatic_cancer',
    '전립선암': 'prostate_cancer',
    '갑상선암': 'thyroid_cancer',
    '혈액암': 'blood_cancer',
    '두경부암': 'head_neck_cancer',
    '암예방': 'cancer_prevention',
    '소아당뇨': 'pediatric_diabetes',
    '소아비만': 'pediatric_obesity',
    '소아심혈관': 'pediatric_cardiovascular',
    '소아신장질환': 'pediatric_kidney_disease',
    '성장부전': 'growth_failure',
    '알레르기': 'allergy_disease',
    '위식도역류': 'gerd',
    '대사이상': 'metabolic_disorder',
    '케톤식이': 'ketogenic_diet',
    '영유아영양': 'infant_nutrition',
  };

  // 영양소 제한 로직이 있는 질환 키 집합
  const restrictionKeys = <String>{
    'diabetes',
    'kidney_disease',
    'anemia',
    'hypertension',
    'hyperlipidemia',
  };

  final companions = <DiseasesTableCompanion>[];

  // JSON에 없는 질환 먼저 추가 (기존 영양 제한 로직과 호환)
  companions.add(DiseasesTableCompanion(
    key: const Value('hypertension'),
    nameKo: const Value('고혈압'),
    category: const Value('성인질환'),
    summary: const Value('나트륨 섭취를 줄이고 칼륨이 풍부한 음식을 섭취하세요.'),
    hasNutrientRestrictions: const Value(true),
    sortOrder: const Value(0),
  ));
  companions.add(DiseasesTableCompanion(
    key: const Value('hyperlipidemia'),
    nameKo: const Value('고지혈증'),
    category: const Value('성인질환'),
    summary: const Value('포화지방과 콜레스테롤 섭취를 제한하세요.'),
    hasNutrientRestrictions: const Value(true),
    sortOrder: const Value(1),
  ));

  // JSON에서 로드
  final jsonStr = await rootBundle
      .loadString('assets/data/disease_diet_guidelines.json');
  final List<dynamic> jsonData = json.decode(jsonStr);

  int sortOrder = 2;
  for (final item in jsonData) {
    final nameKo = item['disease'] as String? ?? '';
    if (nameKo.isEmpty) continue;
    final key = keyMap[nameKo] ?? nameKo.toLowerCase().replaceAll(' ', '_');
    final category = item['category'] as String? ?? '기타';

    // summary: guidelines 첫 번째 항목을 200자로 잘라서 사용
    String? summary;
    final guidelines = item['guidelines'];
    if (guidelines is List && guidelines.isNotEmpty) {
      final first = guidelines.first?.toString() ?? '';
      summary = first.length > 200 ? first.substring(0, 200) : first;
    }

    companions.add(DiseasesTableCompanion(
      key: Value(key),
      nameKo: Value(nameKo),
      category: Value(category),
      summary: Value(summary),
      hasNutrientRestrictions: Value(restrictionKeys.contains(key)),
      sortOrder: Value(sortOrder++),
    ));
  }

  await db.diseasesDao.insertAll(companions);
}

// ─────────────────────────────────────────────
// 4. 알레르겐 시드
// ─────────────────────────────────────────────

Future<void> _seedAllergens(AppDatabase db) async {
  final existing = await db.allergensDao.getAll();
  if (existing.isNotEmpty) return;

  const items = <(String, String, List<String>)>[
    ('dairy', '유제품', ['우유', '치즈', '버터', '크림', '요거트', '유청', '아이스크림']),
    ('gluten', '글루텐', ['밀가루', '빵가루', '파스타', '면', '보리', '귀리', '라면']),
    (
      'nuts',
      '견과류',
      ['아몬드', '호두', '캐슈', '피스타치오', '마카다미아', '잣', '해바라기씨']
    ),
    ('peanuts', '땅콩', ['땅콩', '피넛버터', '땅콩기름']),
    ('eggs', '계란', ['달걀', '계란', '마요네즈']),
    ('shellfish', '갑각류', ['새우', '게', '가재', '랍스터', '크릴']),
    (
      'fish',
      '생선',
      ['고등어', '참치', '연어', '대구', '멸치', '어묵', '명태', '광어']
    ),
    (
      'seafood',
      '해산물',
      ['새우', '게', '오징어', '조개', '홍합', '굴', '전복', '해삼']
    ),
    ('soy', '대두', ['두부', '된장', '간장', '두유', '콩', '청국장', '미소']),
    ('wheat', '밀', ['밀', '밀가루', '빵', '국수', '파스타', '크래커']),
  ];

  final companions = <AllergensTableCompanion>[];
  for (int i = 0; i < items.length; i++) {
    final (key, nameKo, keywords) = items[i];
    companions.add(AllergensTableCompanion(
      key: Value(key),
      nameKo: Value(nameKo),
      keywordsJson: Value(json.encode(keywords)),
      sortOrder: Value(i),
    ));
  }

  await db.allergensDao.insertAll(companions);
}

// ─────────────────────────────────────────────
// 5. 식이 선호도 시드
// ─────────────────────────────────────────────

Future<void> _seedDietaryPreferences(AppDatabase db) async {
  final existing = await db.dietaryPreferencesDao.getAll();
  if (existing.isNotEmpty) return;

  const items = <(String, String, String)>[
    ('vegetarian', '채식', '육류를 제외한 식물성 위주 식단'),
    ('vegan', '비건', '모든 동물성 식품을 제외한 식단'),
    ('halal', '할랄', '이슬람 율법에 따른 식단'),
    ('low_sodium', '저염식', '나트륨 600mg 이하/끼니 식단'),
    ('low_fat', '저지방', '지방 함량을 낮춘 식단'),
    ('low_carb', '저탄수화물', '탄수화물 50g 이하/끼니 식단'),
    ('high_protein', '고단백', '단백질 위주 식단'),
    ('gluten_free', '글루텐 프리', '글루텐을 포함하지 않는 식단'),
  ];

  final companions = <DietaryPreferencesTableCompanion>[];
  for (int i = 0; i < items.length; i++) {
    final (key, nameKo, description) = items[i];
    companions.add(DietaryPreferencesTableCompanion(
      key: Value(key),
      nameKo: Value(nameKo),
      description: Value(description),
      sortOrder: Value(i),
    ));
  }

  await db.dietaryPreferencesDao.insertAll(companions);
}

// ─────────────────────────────────────────────
// 6. 참조 데이터 시드 (카테고리/식사유형/단위/보관장소)
// ─────────────────────────────────────────────

Future<void> _seedReferenceData(AppDatabase db) async {
  final existing = await db.referenceDataDao.getByType('recipe_category');
  if (existing.isNotEmpty) return;

  final companions = <ReferenceDataTableCompanion>[];

  // 레시피 카테고리
  for (final (i, (key, name)) in [
    ('한식', '한식'),
    ('양식', '양식'),
    ('중식', '중식'),
    ('일식', '일식'),
    ('기타', '기타'),
  ].indexed) {
    companions.add(ReferenceDataTableCompanion(
      type: const Value('recipe_category'),
      key: Value(key),
      nameKo: Value(name),
      sortOrder: Value(i),
    ));
  }

  // 식재료 카테고리
  for (final (i, (key, name)) in [
    ('채소', '채소'),
    ('육류', '육류'),
    ('해산물', '해산물'),
    ('유제품', '유제품'),
    ('곡물', '곡물'),
    ('콩류', '콩류'),
    ('가공식품', '가공식품'),
    ('조미료', '조미료'),
    ('발효식품', '발효식품'),
    ('과일', '과일'),
    ('견과류', '견과류'),
    ('기타', '기타'),
  ].indexed) {
    companions.add(ReferenceDataTableCompanion(
      type: const Value('ingredient_category'),
      key: Value(key),
      nameKo: Value(name),
      sortOrder: Value(i),
    ));
  }

  // 식사 유형
  for (final (i, (key, name)) in [
    ('breakfast', '아침'),
    ('lunch', '점심'),
    ('dinner', '저녁'),
    ('snack', '간식'),
  ].indexed) {
    companions.add(ReferenceDataTableCompanion(
      type: const Value('meal_type'),
      key: Value(key),
      nameKo: Value(name),
      sortOrder: Value(i),
    ));
  }

  // 보관 위치
  for (final (i, (key, name)) in [
    ('refrigerator', '냉장'),
    ('freezer', '냉동'),
    ('room_temp', '실온'),
  ].indexed) {
    companions.add(ReferenceDataTableCompanion(
      type: const Value('storage_location'),
      key: Value(key),
      nameKo: Value(name),
      sortOrder: Value(i),
    ));
  }

  // 단위
  for (final (i, (key, name)) in [
    ('g', 'g'),
    ('kg', 'kg'),
    ('ml', 'ml'),
    ('L', 'L'),
    ('개', '개'),
    ('컵', '컵'),
    ('큰술', '큰술'),
    ('작은술', '작은술'),
    ('봉지', '봉지'),
    ('팩', '팩'),
    ('통', '통'),
    ('병', '병'),
    ('장', '장'),
  ].indexed) {
    companions.add(ReferenceDataTableCompanion(
      type: const Value('unit'),
      key: Value(key),
      nameKo: Value(name),
      sortOrder: Value(i),
    ));
  }

  await db.referenceDataDao.insertAll(companions);
}
