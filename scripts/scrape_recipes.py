"""
10000recipe.com에서 레시피를 스크래핑해서 recipes.json에 추가하는 스크립트.
JSON-LD(schema.org/Recipe) 데이터를 우선 사용하고, 없으면 HTML 파싱으로 대체.
"""
import json, re, time, subprocess, sys, io, os, random
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')

RECIPES_PATH = 'C:/Users/broke/projects/refeco/assets/data/recipes.json'
TARGET_COUNT = 150  # 추가 목표

# ─── 기존 데이터 로드 ───────────────────────────────────────────────────────
with open(RECIPES_PATH, encoding='utf-8') as f:
    existing = json.load(f)

existing_ids = {r['id'] for r in existing}
print(f'기존 레시피: {len(existing)}개')

# ─── curl 헬퍼 ─────────────────────────────────────────────────────────────
def fetch(url, retry=3):
    for i in range(retry):
        try:
            result = subprocess.run(
                ['curl', '-s', '-L', '--max-redirs', '5',
                 '-A', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
                 '--connect-timeout', '10', '--max-time', '20',
                 url],
                capture_output=True, timeout=25
            )
            html = result.stdout.decode('utf-8', errors='ignore')
            if len(html) > 500:
                return html
        except Exception as e:
            print(f'  fetch 오류({i+1}): {e}')
        time.sleep(1 + i)
    return ''

# ─── 카테고리 매핑 ──────────────────────────────────────────────────────────
CATEGORY_MAP = {
    '밥': '밥', '죽': '죽', '국': '국/탕', '탕': '국/탕', '찌개': '찌개',
    '전골': '찌개', '면': '면/만두', '만두': '면/만두', '볶음밥': '볶음밥',
    '덮밥': '덮밥', '비빔밥': '비빔밥', '볶음': '볶음', '구이': '구이',
    '튀김': '튀김', '조림': '조림', '무침': '무침/나물', '나물': '무침/나물',
    '샐러드': '샐러드', '전': '전/부침', '부침': '전/부침', '빵': '빵',
    '떡': '떡/과자', '과자': '떡/과자', '케이크': '베이킹', '쿠키': '베이킹',
    '음료': '음료', '주스': '음료', '차': '음료', '스프': '스프/수프',
    '수프': '스프/수프', '소스': '소스/양념', '양념': '소스/양념',
    '절임': '김치/절임', '김치': '김치/절임', '파스타': '파스타',
    '피자': '피자', '샌드위치': '샌드위치', '스테이크': '구이',
}

def guess_category(ld_cat, title):
    if ld_cat:
        for k, v in CATEGORY_MAP.items():
            if k in ld_cat:
                return v
    for k, v in CATEGORY_MAP.items():
        if k in title:
            return v
    return '기타'

# ─── JSON-LD 파싱 ───────────────────────────────────────────────────────────
def parse_ld(html, recipe_id):
    m = re.search(r'application/ld\+json[^>]*>(.*?)</script>', html, re.DOTALL)
    if not m:
        return None
    try:
        ld = json.loads(m.group(1))
    except Exception:
        return None
    if ld.get('@type') != 'Recipe':
        return None

    title = ld.get('name', '').strip()
    if not title:
        return None

    # 인분
    servings = 2
    yield_str = ld.get('recipeYield', '')
    if isinstance(yield_str, list):
        yield_str = yield_str[0] if yield_str else ''
    nums = re.findall(r'\d+', str(yield_str))
    if nums:
        servings = int(nums[0])

    # 조리 시간
    cooking_time = '30분 이내'
    duration = ld.get('totalTime') or ld.get('cookTime', '')
    if duration:
        mins = re.findall(r'(\d+)M', duration.upper())
        if mins:
            m_val = int(mins[0])
            if m_val <= 10:
                cooking_time = '10분 이내'
            elif m_val <= 20:
                cooking_time = '20분 이내'
            elif m_val <= 30:
                cooking_time = '30분 이내'
            elif m_val <= 60:
                cooking_time = '1시간 이내'
            else:
                cooking_time = '1시간 이상'

    # 난이도
    difficulty = '초급'
    diff_str = ld.get('difficulty', '')
    if '중' in diff_str or 'intermediate' in diff_str.lower():
        difficulty = '중급'
    elif '고' in diff_str or '상' in diff_str or 'advanced' in diff_str.lower():
        difficulty = '고급'

    # 카테고리
    ld_cat = ''
    rc = ld.get('recipeCategory')
    if rc:
        ld_cat = rc if isinstance(rc, str) else ' '.join(rc)
    category = guess_category(ld_cat, title)

    # 재료
    ingredients = []
    for ingr in ld.get('recipeIngredient', []):
        ingr = ingr.strip()
        if not ingr or len(ingr) < 2:
            continue
        # "재료명 양" 형식 분리
        parts = ingr.split()
        if len(parts) >= 2:
            name = parts[0]
            amount = ' '.join(parts[1:])
        else:
            name = ingr
            amount = '적당량'
        ingredients.append({'name': name, 'amount': amount})

    if not ingredients:
        return None

    # 조리 단계
    steps = []
    for i, inst in enumerate(ld.get('recipeInstructions', []), 1):
        if isinstance(inst, dict):
            text = inst.get('text', '').strip()
        else:
            text = str(inst).strip()
        text = re.sub(r'\s+', ' ', text)
        if text and len(text) > 5:
            steps.append({'order': i, 'description': text[:300]})

    if not steps:
        return None

    # 태그
    keywords = ld.get('keywords', '')
    if isinstance(keywords, list):
        tags = [k.strip() for k in keywords if k.strip()]
    else:
        tags = [k.strip() for k in str(keywords).split(',') if k.strip()]
    if not tags:
        tags = [w for w in title.split() if len(w) >= 2][:4]

    return {
        'id': recipe_id,
        'title': title,
        'category': category,
        'servings': servings,
        'cookingTime': cooking_time,
        'difficulty': difficulty,
        'tags': tags[:6],
        'ingredients': ingredients,
        'steps': steps,
        'sourceUrl': f'https://www.10000recipe.com/recipe/{recipe_id}',
    }

# ─── 목록 페이지에서 ID 수집 ────────────────────────────────────────────────
def collect_ids_from_list(pages=20):
    ids = []
    categories = [
        ('', '', '', ''),       # 전체
        ('', '1', '', ''),      # 한식
        ('', '2', '', ''),      # 양식
        ('', '3', '', ''),      # 일식
        ('', '4', '', ''),      # 중식
        ('', '5', '', ''),      # 기타외국식
    ]
    for cat1, cat2, cat3, cat4 in categories:
        for page in range(1, pages + 1):
            url = (f'https://www.10000recipe.com/recipe/list.html'
                   f'?cat1={cat1}&cat2={cat2}&cat3={cat3}&cat4={cat4}&page={page}')
            html = fetch(url)
            found = re.findall(r'/recipe/(\d{6,})', html)
            new_ids = [i for i in dict.fromkeys(found)
                       if i not in existing_ids and i not in ids]
            ids.extend(new_ids)
            print(f'  목록 cat2={cat2} p{page}: {len(new_ids)}개 수집 (누적 {len(ids)}개)')
            if len(ids) >= TARGET_COUNT * 2:
                return ids
            time.sleep(0.5)
    return ids

# ─── 메인 ───────────────────────────────────────────────────────────────────
print('\n=== 레시피 ID 수집 시작 ===')
candidate_ids = collect_ids_from_list(pages=15)
print(f'\n후보 ID: {len(candidate_ids)}개')

new_recipes = []
failed = 0

print('\n=== 레시피 상세 스크래핑 시작 ===')
random.shuffle(candidate_ids)

for recipe_id in candidate_ids:
    if len(new_recipes) >= TARGET_COUNT:
        break
    if recipe_id in existing_ids:
        continue

    url = f'https://www.10000recipe.com/recipe/{recipe_id}'
    print(f'[{len(new_recipes)+1}/{TARGET_COUNT}] {recipe_id} 처리 중...', end=' ')

    html = fetch(url)
    if not html:
        print('실패(fetch)')
        failed += 1
        continue

    recipe = parse_ld(html, recipe_id)
    if not recipe:
        print('실패(파싱)')
        failed += 1
        continue

    new_recipes.append(recipe)
    print(f'✓ {recipe["title"][:30]}')
    time.sleep(0.6)

print(f'\n성공: {len(new_recipes)}개, 실패: {failed}개')

# ─── 저장 ───────────────────────────────────────────────────────────────────
all_recipes = existing + new_recipes
with open(RECIPES_PATH, 'w', encoding='utf-8') as f:
    json.dump(all_recipes, f, ensure_ascii=False, indent=2)

print(f'\n저장 완료: 총 {len(all_recipes)}개 → {RECIPES_PATH}')
