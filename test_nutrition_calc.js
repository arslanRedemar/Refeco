/**
 * 레시피 영양 계산 검증 스크립트
 * Dart의 _parseAmount, _unitToGrams, _computeNutritionFromIngredients 로직을 재현
 */
const fs = require('fs');

const recipes = JSON.parse(fs.readFileSync('assets/data/recipes.json', 'utf8'));
const ingredientsArr = JSON.parse(fs.readFileSync('assets/data/ingredients.json', 'utf8'));

// 재료 이름 → 재료 객체 맵
const ingByName = {};
ingredientsArr.forEach(function(i) { ingByName[i.name] = i; });

// ── _parseAmount (Dart 로직 재현) ────────────────────────────────────────────
function parseAmount(amount, ingDefaultUnit) {
  const trimmed = amount.trim();
  // ① 괄호 전용 "(선택)" 등
  if (/^\(.*\)$/.test(trimmed)) return [0.0, '약간'];
  // ② 내장 그램: "소시지 135g"
  const gramEmbed = trimmed.match(/(\d+(?:\.\d+)?)\s*g\b/);
  if (gramEmbed) {
    const g = parseFloat(gramEmbed[1]);
    if (g > 0) return [g, 'g'];
  }
  // ③ 순수 한글
  if (/^[가-힣]+$/.test(trimmed)) {
    return [0.0, trimmed === '솔솔솔' ? '약간' : trimmed];
  }
  // ④ 텍스트 접두사 제거
  const prefixMatch = trimmed.match(/^[^0-9]+/);
  const parseTarget = (prefixMatch && prefixMatch.index === 0 && prefixMatch[0].length < trimmed.length)
    ? trimmed.substring(prefixMatch[0].length).trim()
    : trimmed;
  // ⑤ 혼합 분수: "1+1/2큰술"
  const mixedFrac = parseTarget.match(/^(\d+)\+(\d+)\/(\d+)\s*(.*)$/);
  if (mixedFrac) {
    return [parseInt(mixedFrac[1]) + parseInt(mixedFrac[2]) / parseInt(mixedFrac[3]), (mixedFrac[4].trim() || '개')];
  }
  // ⑥ 틸드 범위: "5~6개"
  const tildeRange = parseTarget.match(/^([\d.]+)~[\d.]+\s*(.*)$/);
  if (tildeRange) {
    return [parseFloat(tildeRange[1]) || 0.0, (tildeRange[2].trim() || '개')];
  }
  // ⑦ 하이픈 범위: "1-1.5T"
  const hyphenRange = parseTarget.match(/^([\d.]+)-([\d.]+)\s*(.*)$/);
  if (hyphenRange) {
    return [parseFloat(hyphenRange[1]) || 0.0, (hyphenRange[3].trim() || '개')];
  }
  // ⑧ 분수: "1/4개"
  const fracMatch = parseTarget.match(/^(\d+)\/(\d+)\s*(.*)$/);
  if (fracMatch) {
    return [parseInt(fracMatch[1]) / parseInt(fracMatch[2]), (fracMatch[3].trim() || '개')];
  }
  // ⑨ 숫자+단위: "2큰술"
  const numMatch = parseTarget.match(/^([\d.]+)\s*(.*)$/);
  if (numMatch) {
    const qty = parseFloat(numMatch[1]) || 0.0;
    let unit = numMatch[2].trim() || '개';
    // defaultUnit 폴백: 단위가 '개'이고 재료 defaultUnit이 다르면 교정
    if (unit === '개' && ingDefaultUnit && ingDefaultUnit !== '개') {
      unit = ingDefaultUnit;
    }
    return [qty, unit];
  }
  return [0.0, trimmed || '개'];
}

// ── _unitToGrams (Dart 로직 재현) ────────────────────────────────────────────
function unitToGrams(quantity, unit, gramsPerUnit) {
  // 1차: "(NNN그램)" 힌트
  const gramHint = unit.match(/\((\d+(?:\.\d+)?)\s*그램\)/);
  if (gramHint) {
    const hint = parseFloat(gramHint[1]);
    if (hint > 0) return quantity * hint;
  }

  // qualifier 제거
  const norm = unit.includes('(') ? unit.substring(0, unit.indexOf('(')).trim() : unit;

  switch (norm) {
    case 'g': case 'G': case '그램': return quantity;
    case 'kg': case 'KG': return quantity * 1000;
    case 'mg': return quantity / 1000;
    case 'ml': case 'mL': case '㎖': return quantity;
    case 'l': case 'L': case '리터': return quantity * 1000;
    case 'cc': return quantity;
    case '잔': return quantity * 100;
    case '큰술': case 'T': case 'Ts': return quantity * 15;
    case '스푼': case '숟가락': case '숟갈': return quantity * 12;
    case '작은술': case 't': case 'ts': case '티스푼': return quantity * 5;
    case '컵': case '종이컵': return quantity * 200;
    case '공기': return quantity * 200;
    case '줌': return quantity > 1 ? quantity * 30 : quantity * 80;
    case '주먹': return quantity * 80;
    case '꼬집': return quantity * 0.3;
    case '조각':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return quantity * 10;
    case '포기':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return quantity * 300;
    case '단':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return quantity * 150;
    case '통':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return quantity * 800;
    case '송이':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return quantity * 300;
    case '줄기': case '뿌리': case '줄':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return quantity * 30;
    case '팩': case '패키지':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return quantity * 200;
    case '봉': case '봉지': case '묶음':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return quantity * 150;
    case '캔':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return quantity * 150;
    case '알':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return quantity * 10;
    case '장': case '쪽': case '대': case '마리': case '모': case '개':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return null;
    case '바퀴': return quantity * 5;
    case '번': return quantity * 0.5;
    case '약간': case '솔솔솔': case '솔솔': case '적당량': case '적당히':
    case '조금': case '소량': case '살짝': case '넉넉히': case '양껏':
    case '취향껏': case '톡': case '톡톡': case '소소히': case '송송':
      return quantity > 0 ? quantity * 2 : 2;
    case '인분':
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return null;
    default:
      if (gramsPerUnit && gramsPerUnit > 0) return quantity * gramsPerUnit;
      return null;
  }
}

// ── 영양 계산 ────────────────────────────────────────────────────────────────
const results = [];
let totalRecipes = 0, recipesWithNutrition = 0, recipesNoNutrition = 0;
let totalIngredients = 0, skippedNoNutrition = 0, skippedNoUnit = 0, calculated = 0;

const unitMissMap = {}; // 처리 못한 단위 집계
const ingMissMap = {};  // 영양 데이터 없는 재료 집계

recipes.forEach(function(recipe) {
  totalRecipes++;
  const servings = recipe.servings || 1;
  const recipeResult = {
    id: recipe.id,
    title: recipe.title,
    servings: servings,
    ingredients: [],
    calories: 0, protein: 0, carbs: 0, fat: 0,
    hasData: false,
    skipped: [],
  };

  (recipe.ingredients || []).forEach(function(ing) {
    totalIngredients++;
    const ingName = ing.name;
    const amount = ing.amount || '';
    const ingData = ingByName[ingName];
    const n = ingData && ingData.nutrition ? ingData.nutrition : null;
    const gpu = ingData ? ingData.gramsPerUnit : null;
    // defaultUnit 폴백 전달
    const [qty, unit] = parseAmount(amount, ingData ? ingData.defaultUnit : undefined);

    // nutrition 없는 재료
    if (!n || (n.caloriesPer100g === 0 && n.proteinPer100g === 0 && n.carbohydratesPer100g === 0)) {
      skippedNoNutrition++;
      ingMissMap[ingName] = (ingMissMap[ingName] || 0) + 1;
      recipeResult.skipped.push({ name: ingName, amount: amount, reason: 'no_nutrition' });
      recipeResult.ingredients.push({ name: ingName, amount: amount, unit: unit, qty: qty, grams: null, calories: null, status: '⚠️영양없음' });
      return;
    }

    const grams = unitToGrams(qty, unit, gpu);
    if (grams === null || grams <= 0) {
      skippedNoUnit++;
      unitMissMap[unit] = (unitMissMap[unit] || 0) + 1;
      recipeResult.skipped.push({ name: ingName, amount: amount, unit: unit, gpu: gpu, reason: 'unit_fail' });
      recipeResult.ingredients.push({ name: ingName, amount: amount, unit: unit, qty: qty, grams: null, calories: null, status: '❌단위변환불가' });
      return;
    }

    calculated++;
    const factor = grams / 100.0;
    const cal = (n.caloriesPer100g || 0) * factor;
    recipeResult.hasData = true;
    recipeResult.calories += cal;
    recipeResult.protein += (n.proteinPer100g || 0) * factor;
    recipeResult.carbs   += (n.carbohydratesPer100g || 0) * factor;
    recipeResult.fat     += (n.fatPer100g || 0) * factor;
    recipeResult.ingredients.push({ name: ingName, amount: amount, unit: unit, qty: qty, grams: grams.toFixed(1), calories: cal.toFixed(1), status: '✅' });
  });

  if (recipeResult.hasData) {
    recipeResult.calories1 = (recipeResult.calories / servings).toFixed(1);
    recipeResult.protein1  = (recipeResult.protein / servings).toFixed(1);
    recipeResult.carbs1    = (recipeResult.carbs / servings).toFixed(1);
    recipeResult.fat1      = (recipeResult.fat / servings).toFixed(1);
    recipesWithNutrition++;
  } else {
    recipesNoNutrition++;
  }

  results.push(recipeResult);
});

// ── 결과 출력 ────────────────────────────────────────────────────────────────
console.log('='.repeat(70));
console.log('레시피 영양 계산 검증 결과');
console.log('='.repeat(70));
console.log(`총 레시피: ${totalRecipes}개`);
console.log(`  영양 계산 성공: ${recipesWithNutrition}개`);
console.log(`  영양 계산 실패(데이터없음): ${recipesNoNutrition}개`);
console.log(`총 재료: ${totalIngredients}개`);
console.log(`  계산됨: ${calculated}개 (${(calculated/totalIngredients*100).toFixed(1)}%)`);
console.log(`  건너뜀(영양없음): ${skippedNoNutrition}개`);
console.log(`  건너뜀(단위변환불가): ${skippedNoUnit}개`);
console.log('');

// 단위 변환 불가 목록
if (Object.keys(unitMissMap).length > 0) {
  console.log('── 단위 변환 불가 (gramsPerUnit도 없음) ──────────────────────────');
  Object.entries(unitMissMap).sort((a,b)=>b[1]-a[1]).forEach(function([u, c]) {
    console.log(`  "${u}" x${c}회`);
  });
  console.log('');
}

// 영양 데이터 없는 재료 상위 목록
const ingMissTop = Object.entries(ingMissMap).sort((a,b)=>b[1]-a[1]).slice(0, 20);
if (ingMissTop.length > 0) {
  console.log('── 영양 데이터 없는 재료 (상위 20개) ─────────────────────────────');
  ingMissTop.forEach(function([name, c]) {
    console.log(`  "${name}" x${c}회`);
  });
  console.log('');
}

// 레시피별 상세 결과
console.log('── 레시피별 상세 결과 ─────────────────────────────────────────────');
results.forEach(function(r) {
  const hasSkip = r.skipped.length > 0;
  const status = r.hasData
    ? (hasSkip ? '⚠️  부분계산' : '✅ 완전계산')
    : '❌ 계산불가';
  console.log('');
  console.log(`[${r.id}] ${r.title} (${r.servings}인분) ${status}`);
  if (r.hasData) {
    console.log(`  1인분: 칼로리=${r.calories1}kcal 단백질=${r.protein1}g 탄수=${r.carbs1}g 지방=${r.fat1}g`);
  }
  // 재료 목록
  r.ingredients.forEach(function(ing) {
    const gramsStr = ing.grams ? `→${ing.grams}g` : '';
    const calStr = ing.calories ? `(${ing.calories}kcal)` : '';
    console.log(`  ${ing.status} ${ing.name} [${ing.amount}] ${gramsStr} ${calStr}`);
  });
});

// 요약: 단위 변환 불가 상세
if (skippedNoUnit > 0) {
  console.log('');
  console.log('── 단위 변환 불가 재료 상세 ────────────────────────────────────────');
  results.forEach(function(r) {
    const unitFails = r.skipped.filter(function(s){ return s.reason === 'unit_fail'; });
    if (unitFails.length > 0) {
      console.log(`  [${r.title}]`);
      unitFails.forEach(function(s) {
        console.log(`    "${s.name}" amount="${s.amount}" unit="${s.unit}" gramsPerUnit=${s.gpu || 'null'}`);
      });
    }
  });
}
