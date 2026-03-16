import openpyxl, json, re, sys
sys.stdout.reconfigure(encoding='utf-8')

BASE = "C:/Users/broke/projects/refeco/assets/data/"

# ── 공통 컬럼 인덱스 (0-based) ──
C_NAME=1; C_MAJ=7; C_MID=11; C_SUB=13; C_CAL=17
C_PROT=19; C_FAT=20; C_CARB=22; C_SUGAR=23; C_FIBER=24
C_CA=25; C_FE=26; C_K=28; C_NA=29; C_VITA=30
C_VITC=36; C_VITD=37; C_CHOL=38; C_SATFAT=39; C_TRFAT=40

def sf(v):
    try: return float(v) if v not in (None, '') else 0.0
    except: return 0.0

def nutr(row):
    return {
        'caloriesPer100g':      sf(row[C_CAL]),
        'proteinPer100g':       sf(row[C_PROT]),
        'fatPer100g':           sf(row[C_FAT]),
        'carbohydratesPer100g': sf(row[C_CARB]),
        'sugarPer100g':         sf(row[C_SUGAR]),
        'fiberPer100g':         sf(row[C_FIBER]),
        'calciumPer100g':       sf(row[C_CA]),
        'ironPer100g':          sf(row[C_FE]),
        'potassiumPer100g':     sf(row[C_K]),
        'sodiumPer100g':        sf(row[C_NA]),
        'vitaminAPer100g':      sf(row[C_VITA]),
        'vitaminCPer100g':      sf(row[C_VITC]),
        'vitaminDPer100g':      sf(row[C_VITD]),
        'cholesterolPer100g':   sf(row[C_CHOL]),
        'saturatedFatPer100g':  sf(row[C_SATFAT]),
        'transFatPer100g':      sf(row[C_TRFAT]),
    }

def clean(name):
    if not name: return ''
    n = re.sub(r'[(\[（【][^)\]）】]*[)\]）】]', '', str(name))
    n = n.replace('_', ' ').strip()
    return n

# 기존 재료 이름 로드
with open(BASE + 'ingredients.json', encoding='utf-8') as f:
    existing = json.load(f)
seen = set(i['name'] for i in existing)
id_counter = [1000]

def new_id():
    id_counter[0] += 1
    return f'db_{id_counter[0]:05d}'

results = []

def add(name, db_cat, ing_cat, unit, row):
    c = clean(name)
    if not c or c in seen: return
    if sf(row[C_CAL]) <= 0 and sf(row[C_PROT]) <= 0: return
    seen.add(c)
    results.append({
        'id': new_id(),
        'name': c,
        'category': ing_cat,
        'defaultUnit': unit,
        'alternativeUnits': [],
        'storageType': '냉장',
        'shelfLifeDays': 7,
        'dbCategory': db_cat,
        'nutrition': nutr(row)
    })

# ══════════════════════════════════════════
# 1. 음식DB - 김치류, 젓갈류, 장류/양념류
# ══════════════════════════════════════════
print("음식DB 로딩...", flush=True)
wb = openpyxl.load_workbook(BASE + "20251229_음식DB 19495건.xlsx", read_only=True, data_only=True)
ws = wb.active

FOOD_MAP = {
    '김치류':       '발효식품',
    '젓갈류':       '해산물',
    '장류, 양념류': '조미료',
}
EXCLUDE_FOOD = ['이디야', '마크니', '오야꼬동', '키마카레', '간편조리세트',
                '소스/드레싱', '팝콘', '카라멜', '범벅', '강회']

for row in ws.iter_rows(min_row=2, values_only=True):
    major = row[C_MAJ]
    if major not in FOOD_MAP: continue
    name = row[C_NAME]
    if not name: continue
    if any(kw in str(name) for kw in EXCLUDE_FOOD): continue
    add(name, major, FOOD_MAP[major], 'g', row)

wb.close()
food_cnt = len(results)
print(f"  음식DB 추출: {food_cnt}건")

# ══════════════════════════════════════════
# 2. 가공식품DB
# ══════════════════════════════════════════
print("가공식품DB 로딩 (시간 소요)...", flush=True)
wb = openpyxl.load_workbook(BASE + "20260130_가공식품DB_250492건.xlsx", read_only=True, data_only=True)
ws = wb.active

seen_sub = {}  # sub_key → True (중분류+소분류 조합으로 대표 1건만 추출)

# 키워드 목록
SAUCE_KW   = ['굴소스', '피쉬소스', '케첩', '마요네즈', '머스타드', '핫소스', '스리라차',
              '우스터', '테리야키', '바베큐', '칠리소스', '두반장', '남플라', '쌈장',
              '초고추장', '쯔유', '스테이크소스', '홀신소스', '오이스터소스', '폰즈']
NOODLE_KW  = ['파스타', '스파게티', '당면', '소면', '냉면', '메밀면', '쌀국수',
              '칼국수', '우동면', '라면사리', '볶음면']
NUT_KW     = ['아몬드', '호두', '땅콩', '캐슈', '피스타치오', '마카다미아', '잣',
              '피칸', '해바라기씨', '호박씨', '참깨', '들깨', '흑임자']
SPICE_KW   = ['후추', '파슬리', '바질', '오레가노', '타임', '로즈마리', '계피',
              '생강가루', '마늘가루', '양파가루', '카이엔', '파프리카', '강황', '큐민']
MEAT_EXCL  = ['피자', '햄버거', '너겟', '핫바', '칵테일', '토핑', '미니꽃']
DRYSEA_KW  = ['멸치', '다시마', '미역', '건새우', '북어', '황태', '오징어채',
              '쥐포', '건오징어', '굴비', '뱅어포', '건다시마', '건미역']
KIM_KW     = ['구운김', '조미김', '도시락김', '김자반', '파래김']
FPASTE_KW  = ['어묵', '게맛살', '맛살']
CHEESE_KW  = ['체다', '모차렐라', '파마산', '고다', '크림치즈', '슬라이스치즈',
              '스트링치즈', '까망베르', '브리', '에담', '그뤼에르']
YOGURT_KW  = ['플레인요거트', '그릭요거트', '떠먹는요거트']
TOFU_KW    = ['두부', '순두부', '연두부', '청국장']
PICKLE_KW  = ['단무지', '깻잎장아찌', '마늘장아찌', '고추장아찌', '오이지', '무말랭이']
JANG_KW    = ['된장', '고추장', '간장', '청국장', '쌈장', '춘장']
GRAIN_KW   = ['귀리', '오트밀', '현미', '흑미', '보리', '찹쌀', '잡곡', '율무', '퀴노아']
FLOUR_KW   = ['강력분', '박력분', '중력분', '밀가루', '쌀가루', '부침가루', '튀김가루', '녹말가루']
OIL_KW     = ['올리브유', '포도씨유', '아보카도오일', '해바라기유', '현미유', '코코넛오일',
              '카놀라유', '콩기름', '옥수수유', '팜유']

def first_match(n, kw_list):
    for kw in kw_list:
        if kw in n:
            return kw
    return None

for row in ws.iter_rows(min_row=2, values_only=True):
    major = row[C_MAJ]
    mid   = str(row[C_MID] or '')
    sub   = str(row[C_SUB] or '')
    name  = row[C_NAME]
    if not name or not major: continue
    n = str(name)

    if major == '식육가공품 및 포장육':
        if '베이컨류' in mid:
            sk = f'베이컨_{sub}'
            if sk in seen_sub or any(kw in n for kw in MEAT_EXCL): continue
            seen_sub[sk] = True; add(name, mid, '육류', 'g', row)
        elif '소시지류' in mid:
            sk = f'소시지_{sub}'
            if sk in seen_sub or any(kw in n for kw in MEAT_EXCL): continue
            seen_sub[sk] = True; add(name, mid, '육류', 'g', row)
        elif '햄류' in mid:
            sk = f'햄_{sub}'
            if sk in seen_sub or any(kw in n for kw in MEAT_EXCL): continue
            seen_sub[sk] = True; add(name, mid, '육류', 'g', row)
        elif '포장육' in mid:
            sk = f'포장육_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '육류', 'g', row)
        elif '건조저장육류' in mid:
            if any(kw in n for kw in ['육포', '장조림']):
                sk = f'건조육_{sub}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '육류', 'g', row)

    elif major == '농산가공식품류':
        if '밀가루류' in mid:
            kw = first_match(n, FLOUR_KW)
            if kw:
                sk = f'밀가루_{kw}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '곡류', 'g', row)
        elif '땅콩 또는 견과류' in mid:
            kw = first_match(n, NUT_KW)
            if kw:
                sk = f'견과_{kw}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '견과류', 'g', row)
        elif '시리얼류' in mid:
            kw = first_match(n, GRAIN_KW)
            if kw:
                sk = f'시리얼_{kw}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '곡류', 'g', row)
        elif '전분류' in mid:
            kw = first_match(n, FLOUR_KW)
            if kw:
                sk = f'전분_{kw}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '곡류', 'g', row)

    elif major == '조미식품':
        if '고춧가루' in mid:
            sk = f'고춧가루_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '조미료', 'g', row)
        elif '식염' in mid:
            sk = f'소금_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '조미료', 'g', row)
        elif '식초류' in mid:
            sk = f'식초_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '조미료', 'ml', row)
        elif '카레' in mid:
            sk = f'카레_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '조미료', 'g', row)
        elif '향신료' in mid:
            kw = first_match(n, SPICE_KW)
            if kw:
                sk = f'향신료_{kw}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '조미료', 'g', row)
        elif '소스류' in mid:
            kw = first_match(n, SAUCE_KW)
            if kw:
                sk = f'소스_{kw}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '조미료', 'ml', row)

    elif major == '수산가공식품류':
        if '가공김' in mid or '조미김' in mid:
            kw = first_match(n, KIM_KW)
            if kw:
                sk = f'김_{kw}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '해조류', 'g', row)
        elif '건포류' in mid:
            kw = first_match(n, DRYSEA_KW)
            if kw:
                sk = f'건어물_{kw}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '해산물', 'g', row)
        elif '어육가공품류' in mid:
            kw = first_match(n, FPASTE_KW)
            if kw:
                sk = f'어묵_{sub}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '해산물', 'g', row)
        elif '젓갈류' in mid:
            sk = f'젓갈_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '해산물', 'g', row)

    elif major == '면류':
        kw = first_match(n, NOODLE_KW)
        if kw:
            sk = f'면_{kw}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '곡류', 'g', row)

    elif major == '식용유지류':
        kw = first_match(n, OIL_KW)
        if kw:
            sk = f'오일_{kw}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '오일/기름', 'ml', row)

    elif major == '유가공품류':
        if '우유류' in mid:
            sk = f'우유_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '유제품/계란', 'ml', row)
        elif '발효유류' in mid:
            kw = first_match(n, YOGURT_KW)
            if kw:
                sk = f'요거트_{kw}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '유제품/계란', 'g', row)
        elif '버터류' in mid:
            sk = f'버터_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '유제품/계란', 'g', row)
        elif '치즈류' in mid:
            kw = first_match(n, CHEESE_KW)
            if kw:
                sk = f'치즈_{kw}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '유제품/계란', 'g', row)
        elif '유크림류' in mid:
            sk = f'유크림_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '유제품/계란', 'ml', row)

    elif major == '장류':
        kw = first_match(n, JANG_KW)
        if kw:
            sk = f'장류_{kw}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '발효식품', 'g', row)

    elif major == '당류':
        if '설탕류' in mid:
            sk = f'설탕_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '감미료', 'g', row)
        elif '올리고당류' in mid:
            sk = f'올리고당_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '감미료', 'ml', row)
        elif '당시럽류' in mid:
            sk = f'시럽_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '감미료', 'ml', row)
        elif '엿류' in mid:
            if any(kw in n for kw in ['물엿', '꿀', '조청']):
                sk = f'엿_{sub}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '감미료', 'ml', row)

    elif major == '두부류 또는 묵류':
        kw = first_match(n, TOFU_KW)
        if kw:
            sk = f'두부_{kw}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '두부/콩류', 'g', row)

    elif major == '절임류 또는 조림류':
        if '김치류' in mid:
            sk = f'김치_{sub}'
            if sk in seen_sub: continue
            seen_sub[sk] = True; add(name, mid, '발효식품', 'g', row)
        elif '절임류' in mid:
            kw = first_match(n, PICKLE_KW)
            if kw:
                sk = f'절임_{kw}'
                if sk in seen_sub: continue
                seen_sub[sk] = True; add(name, mid, '발효식품', 'g', row)

wb.close()
proc_cnt = len(results) - food_cnt
print(f"  가공식품DB 추출: {proc_cnt}건")
print(f"  총 신규: {len(results)}건")

# ── 기존 JSON에 합치기 ──
all_ings = existing + results
with open(BASE + 'ingredients.json', 'w', encoding='utf-8') as f:
    json.dump(all_ings, f, ensure_ascii=False, indent=2)

print(f"\n✅ ingredients.json 업데이트 완료")
print(f"   기존: {len(existing)}건  →  최종: {len(all_ings)}건  (+{len(results)}건)")

from collections import Counter
cats = Counter(i['category'] for i in all_ings)
print("\n카테고리별 분포:")
for cat, cnt in sorted(cats.items(), key=lambda x: -x[1]):
    print(f"  {cat}: {cnt}건")
