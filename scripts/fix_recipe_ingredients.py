"""
레시피 재료명 정규화 스크립트.

처리 내용:
1. recipes.json 재료명 → ingredients.json 정규 이름으로 통일
2. ingredients.json에 없는 재료 신규 추가
3. ingredient_prices.json에 신규 재료 가격 추가
4. 노이즈(형용사·빈값·브랜드명) 재료 제거
"""
import json, sys, re
sys.stdout = __import__('io').TextIOWrapper(sys.stdout.buffer, encoding='utf-8')

RECIPES_PATH = 'assets/data/recipes.json'
INGR_PATH = 'assets/data/ingredients.json'
PRICES_PATH = 'assets/data/ingredient_prices.json'

# ── 로드 ──────────────────────────────────────────────────────────────────────
recipes   = json.load(open(RECIPES_PATH, encoding='utf-8'))
ingr_db   = json.load(open(INGR_PATH, encoding='utf-8'))
prices_db = json.load(open(PRICES_PATH, encoding='utf-8'))

canonical_names = {i['name'] for i in ingr_db}
price_names     = {p['name'] for p in prices_db}

# ── 1. 정규화 매핑 (recipe name → canonical name in ingredients.json) ─────────
# 아래에 없으면 → 그냥 그대로 둠 (신규 추가 대상)
CANONICAL_MAP = {
    # ─ 계란/달걀 동의어
    '달걀':             '계란',
    '달걀노른자':       '계란',
    '달걀프라이':       '계란',
    '계란 노른자':      '계란',
    '계란노른자':       '계란',
    # ─ 맛술/미림
    '미림':             '맛술',
    # ─ 매실
    '매실청':           '매실액기스',
    '매실원액':         '매실액기스',
    '매실액':           '매실액기스',
    # ─ 새우 계열
    '냉동새우':         '새우살',
    '알새우':           '새우살',
    '칵테일새우':       '새우살',
    '새우':             '새우살',
    # ─ 고추가루 표기 통일
    '고추가루':         '고춧가루',
    '후춧가루':         '후추',
    '후추가루':         '후추',
    '블랙페이퍼(흑후추)': '후추',
    # ─ 육수 계열
    '동전육수':         '코인 육수',
    '육수 큐브':        '코인 육수',
    '스톡':             '코인 육수',
    '멸치육수':         '가루육수',
    # ─ 소시지 계열
    '비엔나':           '비엔나소시지',
    '비엔나소세지':     '비엔나소시지',
    '프랑크소세지':     '비엔나소시지',
    '프랑크소시지':     '비엔나소시지',
    '후랑크':           '비엔나소시지',
    '소시지':           '비엔나소시지',
    '슬라이스햄':       '베이컨',
    # ─ 치즈 계열 (이미 ingredients.json에 있는 상세 제품명으로 매핑)
    '모짜렐라치즈':     '모차렐라',
    '피자치즈':         '모차렐라',
    '모짜렐라':         '모차렐라',
    '체다치즈':         '그래지어스 샤프 체다',
    '슬라이스치즈':     '모짜렐라 슬라이스치즈',
    # ─ 양념 계열
    '꽃소금':           '소금',
    '양조간장':         '간장',
    '범일진간장':       '진간장',
    '간마늘':           '다진마늘',
    '통마늘':           '마늘',
    '무염버터':         '버터',
    '볶은통깨':         '통깨',
    '으깬통깨':         '통깨',
    '참깨':             '통깨',
    '깨':               '통깨',
    '2배식초':          '식초',
    '현미식초':         '식초',
    '파슬리':           '건파슬리',
    '매실액기스':       '매실액기스',
    '올리고':           '올리고당',
    '올리고당or물엿':   '올리고당',
    '액젓':             '까나리액젓',
    '멸치액젓':         '까나리액젓',
    '참치액젓':         '참치액',
    '참치':             '참치캔',
    '명란젓':           '명란',
    '현미유':           '100퓨어현미유',
    '올리브유':         'WS엑스트라버진올리브유',
    # ─ 재료 계열
    '공기밥':           '밥',
    '쌀밥':             '밥',
    '현미밥':           '밥',
    '숙주':             '숙주나물',
    '돼지':             '돼지고기',
    '두부면':           '순두부',
    '연두부':           '순두부',
    '다진대파':         '대파',
    '다진파':           '대파',
    '파':               '대파',
    '미소된장':         '된장',
    '미니새송이버섯':   '새송이버섯',
    '어묵':             '볼어묵',
    '크래미맛살':       '크래미',
    '마늘쫑':           '마늘종',   # 신규 추가 예정
    '김치국물':         '김치',
    '케찹':             '케첩',     # 신규 추가 예정
    '토마토파스타소스': '토마토소스', # 신규 추가 예정
    '슈거파우더':       '슈가파우더', # 신규 추가 예정
    '전분':             '감자전분',  # 신규 추가 예정
    '전분가루':         '감자전분',  # 신규 추가 예정
    '파프리카노랑':     '파프리카',  # 신규 추가 예정
    '파프리카빨강':     '파프리카',  # 신규 추가 예정
    '양배추채':         '양배추',    # 신규 추가 예정
    '소면':             '소면',      # 신규 추가 예정
    '우동면':           '튀김우동면',
    '밀가루':           '밀가루',    # 신규 추가 예정
    '부침가루':         '부침가루',  # 신규 추가 예정
    '튀김가루':         '부침가루',  # 신규 추가 예정 (부침가루와 동일)
    '기름':             '식용유',
    '허니':             '꿀',        # 신규 추가 예정
    '조미김':           'K-WOOK\'S어린이조미김',
    '소주':             '청주',      # 청주로 대체 (조리용 알코올)
    '오징어채':         '오징어채',  # 신규 추가 예정
    '얼갈이':           '얼갈이배추', # 신규 추가 예정
}

# ─ similar match 중 신규 추가 필요한 것들 (canonical 이름이 아직 없음)
# CANONICAL_MAP에서 value가 아직 ingredients.json에 없는 경우:
# 마늘종, 케첩, 토마토소스, 슈가파우더, 감자전분, 파프리카, 양배추,
# 소면, 밀가루, 부침가루, 꿀, 청주, 오징어채, 얼갈이배추 → NEW_INGREDIENTS에 포함

# ── 2. 제거할 노이즈 재료명 ────────────────────────────────────────────────────
NOISE = {
    '\u200b',               # 제로폭 공백
    '\u200b양상추',         # 보이지 않는 문자 포함 → 아래서 양상추로 fix
    '고운',                  # 형용사만
    '깐',                    # 형용사만
    '노란',                  # 형용사만
    '냉동',                  # 형용사만
    '납작',                  # 형용사만
    '다진',                  # 형용사만
    '부침용',                # 형용사만
    '빨간',                  # 형용사만
    '손질',                  # 형용사만
    '송송',                  # 형용사만
    '송송썰은',              # 형용사만
    '아기',                  # 형용사만
    '통',                    # 단어 너무 짧고 모호
    '팩',                    # 포장 단위
    '물',                    # 물은 재료 계산 불필요
    '소금•후추',             # 합성 재료
    '스테비아',              # 브랜드 요거트에 잘못 매핑
    '기타',                  # 의미 없음
    '범일',                  # 브랜드명
    '둥이네',                # 브랜드명
    '몽쉘카카오맛',          # 브랜드명
    '청정원오리엔탈드레싱',  # 브랜드명
    '부침용',
    '칵테일',                # 형용사만 (칵테일새우로 완성된 것은 CANONICAL_MAP에서 처리)
    '스테비아',
    '허니',                  # 허니 단독은 꿀로 매핑해야 하나 단독이면 삭제 (CANONICAL_MAP에서 처리)
}

# ── 3. 신규 추가 재료 목록 ────────────────────────────────────────────────────
# (ingredients.json + ingredient_prices.json 둘 다 추가)
NEW_INGREDIENTS = [
    # ─ 육류
    {'name':'삼겹살',       'category':'육류',       'defaultUnit':'g',   'storageType':'냉장', 'price':2200, 'priceUnit':'g', 'priceUnitSize':100},
    {'name':'대패삼겹살',   'category':'육류',       'defaultUnit':'g',   'storageType':'냉동', 'price':2500, 'priceUnit':'g', 'priceUnitSize':100},
    {'name':'차돌박이',     'category':'육류',       'defaultUnit':'g',   'storageType':'냉장', 'price':3500, 'priceUnit':'g', 'priceUnitSize':100},
    {'name':'우삼겹',       'category':'육류',       'defaultUnit':'g',   'storageType':'냉장', 'price':3000, 'priceUnit':'g', 'priceUnitSize':100},
    {'name':'항정살',       'category':'육류',       'defaultUnit':'g',   'storageType':'냉장', 'price':2000, 'priceUnit':'g', 'priceUnitSize':100},
    {'name':'앞다리살',     'category':'육류',       'defaultUnit':'g',   'storageType':'냉장', 'price':1200, 'priceUnit':'g', 'priceUnitSize':100},
    {'name':'닭가슴살',     'category':'육류',       'defaultUnit':'g',   'storageType':'냉장', 'price':350,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'닭고기',       'category':'육류',       'defaultUnit':'g',   'storageType':'냉장', 'price':450,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'닭다리살',     'category':'육류',       'defaultUnit':'g',   'storageType':'냉장', 'price':600,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'닭봉',         'category':'육류',       'defaultUnit':'g',   'storageType':'냉장', 'price':500,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'닭안심',       'category':'육류',       'defaultUnit':'g',   'storageType':'냉장', 'price':400,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'다진소고기',   'category':'육류',       'defaultUnit':'g',   'storageType':'냉장', 'price':3000, 'priceUnit':'g', 'priceUnitSize':100},
    {'name':'돈가스',       'category':'가공식품',   'defaultUnit':'g',   'storageType':'냉동', 'price':1500, 'priceUnit':'g', 'priceUnitSize':100},
    # ─ 채소
    {'name':'가지',         'category':'채소',       'defaultUnit':'개',  'storageType':'냉장', 'price':800,  'priceUnit':'개','priceUnitSize':1},
    {'name':'감자',         'category':'채소',       'defaultUnit':'개',  'storageType':'실온', 'price':500,  'priceUnit':'개','priceUnitSize':1},
    {'name':'고구마',       'category':'채소',       'defaultUnit':'개',  'storageType':'실온', 'price':600,  'priceUnit':'개','priceUnitSize':1},
    {'name':'깻잎',         'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':800,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'무',           'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':80,   'priceUnit':'g', 'priceUnitSize':100},
    {'name':'배추',         'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':80,   'priceUnit':'g', 'priceUnitSize':100},
    {'name':'버섯',         'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':500,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'브로콜리',     'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':350,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'부추',         'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':400,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'상추',         'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':500,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'시금치',       'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':400,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'양배추',       'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':100,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'양상추',       'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':300,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'알배추',       'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':200,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'오이',         'category':'채소',       'defaultUnit':'개',  'storageType':'냉장', 'price':700,  'priceUnit':'개','priceUnitSize':1},
    {'name':'쪽파',         'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':300,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'꽈리고추',     'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':500,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'청경채',       'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':400,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'봄동',         'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':300,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'냉이',         'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':600,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'영양부추',     'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':400,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'취나물',       'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':500,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'느타리버섯',   'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':500,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'파프리카',     'category':'채소',       'defaultUnit':'개',  'storageType':'냉장', 'price':1200, 'priceUnit':'개','priceUnitSize':1},
    {'name':'홍고추',       'category':'채소',       'defaultUnit':'개',  'storageType':'냉장', 'price':100,  'priceUnit':'개','priceUnitSize':1},
    {'name':'풋고추',       'category':'채소',       'defaultUnit':'개',  'storageType':'냉장', 'price':80,   'priceUnit':'개','priceUnitSize':1},
    {'name':'매운고추',     'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':400,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'마늘종',       'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':500,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'얼갈이배추',   'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':200,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'새싹채소',     'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':500,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'샐러드채소',   'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':400,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'토마토',       'category':'채소',       'defaultUnit':'개',  'storageType':'냉장', 'price':800,  'priceUnit':'개','priceUnitSize':1},
    # ─ 해조류
    {'name':'다시마',       'category':'해조류',     'defaultUnit':'g',   'storageType':'실온', 'price':600,  'priceUnit':'g', 'priceUnitSize':100},
    # ─ 해산물
    {'name':'굴',           'category':'해산물',     'defaultUnit':'g',   'storageType':'냉장', 'price':1200, 'priceUnit':'g', 'priceUnitSize':100},
    {'name':'오징어',       'category':'해산물',     'defaultUnit':'g',   'storageType':'냉장', 'price':900,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'오징어채',     'category':'해산물',     'defaultUnit':'g',   'storageType':'실온', 'price':900,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'건새우',       'category':'해산물',     'defaultUnit':'g',   'storageType':'실온', 'price':1500, 'priceUnit':'g', 'priceUnitSize':100},
    {'name':'멸치',         'category':'해산물',     'defaultUnit':'g',   'storageType':'실온', 'price':800,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'진미채',       'category':'해산물',     'defaultUnit':'g',   'storageType':'실온', 'price':800,  'priceUnit':'g', 'priceUnitSize':100},
    # ─ 유제품/계란
    {'name':'우유',         'category':'유제품/계란','defaultUnit':'ml',  'storageType':'냉장', 'price':100,  'priceUnit':'ml','priceUnitSize':100},
    {'name':'메추리알',     'category':'유제품/계란','defaultUnit':'개',  'storageType':'냉장', 'price':100,  'priceUnit':'개','priceUnitSize':1},
    {'name':'치즈',         'category':'유제품/계란','defaultUnit':'g',   'storageType':'냉장', 'price':1500, 'priceUnit':'g', 'priceUnitSize':100},
    {'name':'치즈분말',     'category':'유제품/계란','defaultUnit':'g',   'storageType':'실온', 'price':2000, 'priceUnit':'g', 'priceUnitSize':100},
    # ─ 가공식품
    {'name':'납작어묵',     'category':'가공식품',   'defaultUnit':'g',   'storageType':'냉장', 'price':500,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'사각어묵',     'category':'가공식품',   'defaultUnit':'g',   'storageType':'냉장', 'price':500,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'만두',         'category':'가공식품',   'defaultUnit':'개',  'storageType':'냉동', 'price':300,  'priceUnit':'개','priceUnitSize':1},
    {'name':'떡볶이떡',     'category':'가공식품',   'defaultUnit':'g',   'storageType':'냉장', 'price':400,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'떡국떡',       'category':'가공식품',   'defaultUnit':'g',   'storageType':'냉동', 'price':300,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'가래떡',       'category':'가공식품',   'defaultUnit':'g',   'storageType':'냉장', 'price':250,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'라이스페이퍼', 'category':'가공식품',   'defaultUnit':'장',  'storageType':'실온', 'price':50,   'priceUnit':'장','priceUnitSize':1},
    {'name':'햇반',         'category':'가공식품',   'defaultUnit':'개',  'storageType':'실온', 'price':1500, 'priceUnit':'개','priceUnitSize':1},
    {'name':'식빵',         'category':'가공식품',   'defaultUnit':'g',   'storageType':'실온', 'price':350,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'모닝빵',       'category':'가공식품',   'defaultUnit':'개',  'storageType':'실온', 'price':300,  'priceUnit':'개','priceUnitSize':1},
    {'name':'도토리묵',     'category':'가공식품',   'defaultUnit':'g',   'storageType':'냉장', 'price':300,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'스위트콘',     'category':'가공식품',   'defaultUnit':'g',   'storageType':'실온', 'price':300,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'감자전분',     'category':'가공식품',   'defaultUnit':'g',   'storageType':'실온', 'price':150,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'베이킹파우더', 'category':'가공식품',   'defaultUnit':'g',   'storageType':'실온', 'price':200,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'박력분',       'category':'가공식품',   'defaultUnit':'g',   'storageType':'실온', 'price':150,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'밀가루',       'category':'가공식품',   'defaultUnit':'g',   'storageType':'실온', 'price':150,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'부침가루',     'category':'가공식품',   'defaultUnit':'g',   'storageType':'실온', 'price':200,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'당면',         'category':'가공식품',   'defaultUnit':'g',   'storageType':'실온', 'price':300,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'소면',         'category':'곡류/면류',  'defaultUnit':'g',   'storageType':'실온', 'price':150,  'priceUnit':'g', 'priceUnitSize':100},
    # ─ 과일
    {'name':'레몬',         'category':'과일',       'defaultUnit':'개',  'storageType':'냉장', 'price':800,  'priceUnit':'개','priceUnitSize':1},
    {'name':'아보카도',     'category':'과일',       'defaultUnit':'개',  'storageType':'냉장', 'price':2500, 'priceUnit':'개','priceUnitSize':1},
    {'name':'옥수수',       'category':'채소',       'defaultUnit':'개',  'storageType':'실온', 'price':800,  'priceUnit':'개','priceUnitSize':1},
    # ─ 견과류
    {'name':'아몬드',       'category':'견과류',     'defaultUnit':'g',   'storageType':'실온', 'price':2000, 'priceUnit':'g', 'priceUnitSize':100},
    # ─ 감미료
    {'name':'꿀',           'category':'감미료',     'defaultUnit':'큰술', 'storageType':'실온', 'price':300,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'물엿',         'category':'감미료',     'defaultUnit':'큰술', 'storageType':'실온', 'price':150,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'알룰로스',     'category':'감미료',     'defaultUnit':'큰술', 'storageType':'실온', 'price':200,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'원당',         'category':'감미료',     'defaultUnit':'g',   'storageType':'실온', 'price':100,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'슈가파우더',   'category':'감미료',     'defaultUnit':'g',   'storageType':'실온', 'price':200,  'priceUnit':'g', 'priceUnitSize':100},
    # ─ 양념/조미료
    {'name':'생강',         'category':'채소',       'defaultUnit':'g',   'storageType':'냉장', 'price':500,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'다시다',       'category':'양념',       'defaultUnit':'작은술','storageType':'실온','price':100, 'priceUnit':'작은술','priceUnitSize':1},
    {'name':'청주',         'category':'양념',       'defaultUnit':'큰술', 'storageType':'실온', 'price':120,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'쯔유',         'category':'양념',       'defaultUnit':'큰술', 'storageType':'실온', 'price':200,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'카레가루',     'category':'양념',       'defaultUnit':'큰술', 'storageType':'실온', 'price':150,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'들깨가루',     'category':'양념',       'defaultUnit':'큰술', 'storageType':'실온', 'price':200,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'연겨자',       'category':'양념',       'defaultUnit':'큰술', 'storageType':'실온', 'price':150,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'와사비',       'category':'양념',       'defaultUnit':'큰술', 'storageType':'실온', 'price':200,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'검은깨',       'category':'양념',       'defaultUnit':'큰술', 'storageType':'실온', 'price':300,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'홀그레인머스터드','category':'조미료',  'defaultUnit':'큰술', 'storageType':'실온', 'price':400,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'케첩',         'category':'조미료',     'defaultUnit':'큰술', 'storageType':'실온', 'price':150,  'priceUnit':'큰술','priceUnitSize':1},
    {'name':'토마토소스',   'category':'조미료',     'defaultUnit':'g',   'storageType':'실온', 'price':300,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'스리라차소스', 'category':'조미료',     'defaultUnit':'ml',  'storageType':'실온', 'price':400,  'priceUnit':'ml', 'priceUnitSize':100},
    {'name':'연와사비',     'category':'양념',       'defaultUnit':'큰술', 'storageType':'실온', 'price':200,  'priceUnit':'큰술','priceUnitSize':1},
    # ─ 향신료
    {'name':'바질',         'category':'향신료',     'defaultUnit':'g',   'storageType':'실온', 'price':800,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'파슬리가루',   'category':'향신료',     'defaultUnit':'g',   'storageType':'실온', 'price':600,  'priceUnit':'g', 'priceUnitSize':100},
    {'name':'페페론치노',   'category':'향신료',     'defaultUnit':'g',   'storageType':'실온', 'price':800,  'priceUnit':'g', 'priceUnitSize':100},
]

# ── 4. 신규 재료 추가 ─────────────────────────────────────────────────────────
existing_names = {i['name'] for i in ingr_db}
existing_price_names = {p['name'] for p in prices_db}

new_ing_id = max(int(i['id'].split('_')[1]) for i in ingr_db) + 1
added_ingredients = []
added_prices      = []

for ni in NEW_INGREDIENTS:
    name = ni['name']
    if name in existing_names:
        continue  # 이미 존재
    # ingredients.json 항목
    ing_entry = {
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
    }
    ingr_db.append(ing_entry)
    existing_names.add(name)
    new_ing_id += 1
    added_ingredients.append(name)

    # ingredient_prices.json 항목
    if name not in existing_price_names:
        price_entry = {
            'name': name,
            'pricePerUnit': float(ni['price']),
            'unit': ni['priceUnit'],
            'unitSize': float(ni['priceUnitSize']),
        }
        prices_db.append(price_entry)
        existing_price_names.add(name)
        added_prices.append(name)

print(f'신규 재료 추가: {len(added_ingredients)}개')
for n in added_ingredients:
    print(f'  + {n}')

# ── 5. CANONICAL_MAP 중 아직 없는 타겟 검증 ──────────────────────────────────
current_names = {i['name'] for i in ingr_db}
for k, v in CANONICAL_MAP.items():
    if v and v not in current_names:
        print(f'  WARNING: CANONICAL_MAP[{k!r}]={v!r} 가 ingredients.json에 없음')

# ── 6. recipes.json 재료명 정규화 ─────────────────────────────────────────────
stats = {'exact':0, 'remapped':0, 'noise_removed':0, 'unknown':0}
unknown_set = set()

def normalize_name(raw: str) -> str | None:
    """recipe 재료명 → canonical 이름. None이면 제거."""
    name = raw.strip()
    # 보이지 않는 문자 제거
    name = re.sub(r'[\u200b\u200c\u200d\ufeff]', '', name).strip()
    if not name:
        return None
    if name in NOISE:
        return None
    if name in CANONICAL_MAP:
        return CANONICAL_MAP[name]
    return name  # 그대로 유지 (이미 canonical이거나 신규 추가됨)

for recipe in recipes:
    new_ingredients = []
    for ing in recipe.get('ingredients', []):
        raw_name = (ing.get('name') or ing.get('ingredientName') or '').strip()
        canonical = normalize_name(raw_name)
        if canonical is None:
            stats['noise_removed'] += 1
            continue
        if canonical != raw_name:
            stats['remapped'] += 1
        elif canonical in current_names:
            stats['exact'] += 1
        else:
            stats['unknown'] += 1
            unknown_set.add(canonical)
        # 이름 업데이트
        if 'name' in ing:
            ing['name'] = canonical
        if 'ingredientName' in ing:
            ing['ingredientName'] = canonical
        new_ingredients.append(ing)
    recipe['ingredients'] = new_ingredients

print(f'\n레시피 재료 정규화:')
print(f'  정확 일치: {stats["exact"]}')
print(f'  이름 변경: {stats["remapped"]}')
print(f'  노이즈 제거: {stats["noise_removed"]}')
print(f'  미매핑(신규 추가된 것 포함): {stats["unknown"]}')
if unknown_set:
    print(f'  미매핑 목록: {sorted(unknown_set)}')

# ── 7. 저장 ───────────────────────────────────────────────────────────────────
with open(RECIPES_PATH, 'w', encoding='utf-8') as f:
    json.dump(recipes, f, ensure_ascii=False, indent=2)
with open(INGR_PATH, 'w', encoding='utf-8') as f:
    json.dump(ingr_db, f, ensure_ascii=False, indent=2)
with open(PRICES_PATH, 'w', encoding='utf-8') as f:
    json.dump(prices_db, f, ensure_ascii=False, indent=2)

print(f'\n저장 완료:')
print(f'  recipes.json: {len(recipes)}개 레시피')
print(f'  ingredients.json: {len(ingr_db)}개 재료')
print(f'  ingredient_prices.json: {len(prices_db)}개 가격')
