"""
미매핑 재료 보완 패치 스크립트.

처리 내용:
1. 미매핑 8개 → CANONICAL_MAP 추가 또는 신규 재료 추가
2. 조미김 CANONICAL_MAP 수정 (curly apostrophe 대응)
"""
import json, sys
sys.stdout = __import__('io').TextIOWrapper(sys.stdout.buffer, encoding='utf-8')

RECIPES_PATH = 'assets/data/recipes.json'
INGR_PATH    = 'assets/data/ingredients.json'
PRICES_PATH  = 'assets/data/ingredient_prices.json'

recipes   = json.load(open(RECIPES_PATH, encoding='utf-8'))
ingr_db   = json.load(open(INGR_PATH, encoding='utf-8'))
prices_db = json.load(open(PRICES_PATH, encoding='utf-8'))

existing_names = {i['name'] for i in ingr_db}
existing_prices = {p['name'] for p in prices_db}

# 실제 K-WOOK 이름 (curly apostrophe)
KWOOD_NAME = 'K-WOOK\u2019S어린이조미김'

# 미매핑 → canonical 매핑 추가
PATCH_CANONICAL = {
    '돈까스':     '돈가스',           # 이미 ingredients.json에 있음
    '땡초':       '풋고추',           # 이미 추가됨
    '올리브오일': 'WS엑스트라버진올리브유',  # 이미 있음
    '완숙토마토': '토마토',           # 이미 추가됨
    '조미김':     KWOOD_NAME,         # curly apostrophe
}

# 신규 추가할 재료 (ingredients.json + prices.json)
NEW_INGREDIENTS = [
    {'name': '들깨',   'category': '양념',   'defaultUnit': '큰술', 'storageType': '실온', 'price': 200, 'priceUnit': '큰술', 'priceUnitSize': 1},
    {'name': '딸기잼', 'category': '가공식품','defaultUnit': '큰술', 'storageType': '냉장', 'price': 150, 'priceUnit': '큰술', 'priceUnitSize': 1},
    {'name': '초콜릿', 'category': '가공식품','defaultUnit': 'g',   'storageType': '실온', 'price': 2000,'priceUnit': 'g', 'priceUnitSize': 100},
    {'name': '햄',     'category': '가공식품','defaultUnit': 'g',   'storageType': '냉장', 'price': 500, 'priceUnit': 'g', 'priceUnitSize': 100},
]

# ── 신규 재료 추가 ──────────────────────────────────────────────────────────
new_ing_id = max(int(i['id'].split('_')[1]) for i in ingr_db) + 1
added = []
for ni in NEW_INGREDIENTS:
    name = ni['name']
    if name in existing_names:
        print(f'이미 존재: {name}')
        continue
    ingr_db.append({
        'id': f'ing_{new_ing_id:03d}',
        'name': name,
        'category': ni['category'],
        'defaultUnit': ni['defaultUnit'],
        'alternativeUnits': [],
        'storageType': ni.get('storageType', '냉장'),
        'shelfLifeDays': 7,
        'nutrition': {
            'caloriesPer100g': 0.0, 'proteinPer100g': 0.0, 'fatPer100g': 0.0,
            'carbohydratesPer100g': 0.0, 'sugarPer100g': 0.0, 'fiberPer100g': 0.0,
            'calciumPer100g': 0.0, 'ironPer100g': 0.0, 'potassiumPer100g': 0.0,
            'sodiumPer100g': 0.0, 'vitaminAPer100g': 0.0, 'vitaminCPer100g': 0.0,
            'vitaminDPer100g': 0.0, 'cholesterolPer100g': 0.0,
            'saturatedFatPer100g': 0.0, 'transFatPer100g': 0.0,
        }
    })
    existing_names.add(name)
    new_ing_id += 1
    added.append(name)

    if name not in existing_prices:
        prices_db.append({
            'name': name,
            'pricePerUnit': float(ni['price']),
            'unit': ni['priceUnit'],
            'unitSize': float(ni['priceUnitSize']),
        })
        existing_prices.add(name)

print(f'신규 재료 추가: {added}')

# ── PATCH_CANONICAL로 recipes.json 재료명 수정 ─────────────────────────────
import re
stats = {'remapped': 0, 'unknown': 0}
unknown_set = set()
current_names = {i['name'] for i in ingr_db}

def normalize(raw):
    name = re.sub(r'[\u200b\u200c\u200d\ufeff]', '', raw).strip()
    if not name:
        return None
    if name in PATCH_CANONICAL:
        return PATCH_CANONICAL[name]
    return name

for recipe in recipes:
    for ing in recipe.get('ingredients', []):
        raw = (ing.get('ingredientName') or ing.get('name') or '').strip()
        canonical = normalize(raw)
        if canonical is None:
            continue
        if canonical != raw:
            stats['remapped'] += 1
            if 'name' in ing:
                ing['name'] = canonical
            if 'ingredientName' in ing:
                ing['ingredientName'] = canonical
        elif canonical not in current_names:
            stats['unknown'] += 1
            unknown_set.add(canonical)

print(f'추가 이름 변경: {stats["remapped"]}개')
if unknown_set:
    print(f'여전히 미매핑: {sorted(unknown_set)}')
else:
    print('미매핑 없음 - 모든 재료 처리 완료!')

# ── 저장 ────────────────────────────────────────────────────────────────────
with open(RECIPES_PATH, 'w', encoding='utf-8') as f:
    json.dump(recipes, f, ensure_ascii=False, indent=2)
with open(INGR_PATH, 'w', encoding='utf-8') as f:
    json.dump(ingr_db, f, ensure_ascii=False, indent=2)
with open(PRICES_PATH, 'w', encoding='utf-8') as f:
    json.dump(prices_db, f, ensure_ascii=False, indent=2)

print(f'\n저장 완료:')
print(f'  ingredients.json: {len(ingr_db)}개 재료')
print(f'  ingredient_prices.json: {len(prices_db)}개 가격')
