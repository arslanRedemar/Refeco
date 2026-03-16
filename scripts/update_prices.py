#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ingredient_prices.json 업데이트 스크립트
A) ingredients.json에만 있는 항목 가격 추가
B) 중복 이름 통일 (체다치즈/체다 치즈 등)
C) 브랜드명의 일반명 aliases 추가
"""
import json
import sys

sys.stdout.reconfigure(encoding='utf-8')

PRICES_PATH = "C:/Users/broke/projects/refeco/assets/data/ingredient_prices.json"

with open(PRICES_PATH, encoding="utf-8") as f:
    prices = json.load(f)

existing = {p["name"] for p in prices}

# 추가할 새 항목들
# {"name", "pricePerUnit", "unit", "unitSize"}
# unit: g/ml → unitSize=100,  개/마리/장/봉지/모/캔/큰술/작은술/포/대/쪽/줌 → unitSize=1
new_entries = [
    # ─────────────── A. 채소/과일 ───────────────
    {"name": "가시오이",          "pricePerUnit": 1500.0, "unit": "개",   "unitSize": 1.0},
    {"name": "각종자투리 야채",    "pricePerUnit": 300.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "각종채소",          "pricePerUnit": 300.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "냉장고속채소",      "pricePerUnit": 300.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "대추",              "pricePerUnit": 100.0,  "unit": "개",   "unitSize": 1.0},
    {"name": "돌나물",            "pricePerUnit": 500.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "미니파프리카",      "pricePerUnit": 800.0,  "unit": "개",   "unitSize": 1.0},
    {"name": "밤",                "pricePerUnit": 200.0,  "unit": "개",   "unitSize": 1.0},
    {"name": "배",                "pricePerUnit": 2500.0, "unit": "개",   "unitSize": 1.0},
    {"name": "블루베리",          "pricePerUnit": 1500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "사과",              "pricePerUnit": 1500.0, "unit": "개",   "unitSize": 1.0},
    {"name": "갈은사과",          "pricePerUnit": 300.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "연근",              "pricePerUnit": 800.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "오이고추",          "pricePerUnit": 300.0,  "unit": "개",   "unitSize": 1.0},
    {"name": "양송이버섯",        "pricePerUnit": 400.0,  "unit": "개",   "unitSize": 1.0},
    {"name": "표고버섯",          "pricePerUnit": 500.0,  "unit": "개",   "unitSize": 1.0},
    {"name": "피망",              "pricePerUnit": 600.0,  "unit": "개",   "unitSize": 1.0},
    {"name": "참나물",            "pricePerUnit": 500.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "숙주",              "pricePerUnit": 400.0,  "unit": "g",    "unitSize": 100.0},   # 숙주나물 별칭
    # ─────────────── A. 수산물/해산물 ───────────────
    {"name": "고등어",            "pricePerUnit": 1500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "낙지",              "pricePerUnit": 3000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "날치알",            "pricePerUnit": 3000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "삼치",              "pricePerUnit": 2000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "쭈꾸미",            "pricePerUnit": 3000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "밥새우",            "pricePerUnit": 5000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "건미역",            "pricePerUnit": 3500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "갈치 속젓",         "pricePerUnit": 700.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "꽁치 액젓",         "pricePerUnit": 500.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "까나리 액젓",       "pricePerUnit": 200.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "멸치액젓",          "pricePerUnit": 150.0,  "unit": "큰술", "unitSize": 1.0},
    {"name": "육젓",              "pricePerUnit": 600.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "참치액젓",          "pricePerUnit": 150.0,  "unit": "큰술", "unitSize": 1.0},
    # ─────────────── A. 육류 ───────────────
    {"name": "갈비",              "pricePerUnit": 4000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "돼지고기 다짐육",   "pricePerUnit": 1500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "소고기 국거리용",   "pricePerUnit": 4000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "소고기 다짐육",     "pricePerUnit": 4000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "소고기등심",        "pricePerUnit": 8000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "소시지",            "pricePerUnit": 600.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "모둠소시지",        "pricePerUnit": 1200.0, "unit": "g",    "unitSize": 100.0},
    {"name": "슬라이스햄",        "pricePerUnit": 600.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "두툼한 베이컨",     "pricePerUnit": 1500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "저염 햄",           "pricePerUnit": 500.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "캔햄",              "pricePerUnit": 800.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "홍두깨 육포",       "pricePerUnit": 3000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "훈제 닭다리",       "pricePerUnit": 700.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "훈제오리",          "pricePerUnit": 1500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "치킨너겟",          "pricePerUnit": 700.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "닭가슴살 통조림",   "pricePerUnit": 2500.0, "unit": "캔",   "unitSize": 1.0},
    # ─────────────── A. 유제품/달걀 ───────────────
    {"name": "계란노른자",        "pricePerUnit": 150.0,  "unit": "개",   "unitSize": 1.0},
    {"name": "그릭 요거트",       "pricePerUnit": 400.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "그릭요거트",        "pricePerUnit": 400.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "딸기 요거트",       "pricePerUnit": 200.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "목장 우유",         "pricePerUnit": 250.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "식물성 음료",       "pricePerUnit": 300.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "유기농 생크림",     "pricePerUnit": 500.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "플레인 요거트",     "pricePerUnit": 300.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "라이트 크림치즈",   "pricePerUnit": 1200.0, "unit": "g",    "unitSize": 100.0},
    # ─────────────── A. 치즈 ───────────────
    {"name": "까망베르 치즈",     "pricePerUnit": 3000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "모짜렐라치즈",      "pricePerUnit": 1500.0, "unit": "g",    "unitSize": 100.0},  # 모차렐라 별칭
    {"name": "브리 치즈",         "pricePerUnit": 3000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "슬라이스치즈",      "pricePerUnit": 1500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "스트링 치즈",       "pricePerUnit": 1200.0, "unit": "g",    "unitSize": 100.0},
    {"name": "체다 치즈",         "pricePerUnit": 2000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "체다치즈",          "pricePerUnit": 2000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "파마산 치즈",       "pricePerUnit": 2500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "파마산치즈",        "pricePerUnit": 2500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "피자치즈",          "pricePerUnit": 1500.0, "unit": "g",    "unitSize": 100.0},
    # ─────────────── A. 가공식품/간편식 ───────────────
    {"name": "고추참치",          "pricePerUnit": 2000.0, "unit": "캔",   "unitSize": 1.0},
    {"name": "도시락김",          "pricePerUnit": 500.0,  "unit": "봉지", "unitSize": 1.0},
    {"name": "조미김",            "pricePerUnit": 500.0,  "unit": "봉지", "unitSize": 1.0},
    {"name": "김",                "pricePerUnit": 80.0,   "unit": "장",   "unitSize": 1.0},
    {"name": "버터간장 김자반",   "pricePerUnit": 900.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "어묵",              "pricePerUnit": 500.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "어묵바",            "pricePerUnit": 600.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "어묵 베이컨말이",   "pricePerUnit": 700.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "맛살",              "pricePerUnit": 500.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "김밥맛살",          "pricePerUnit": 500.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "포기김치",          "pricePerUnit": 250.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "연두부",            "pricePerUnit": 300.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "쥐포튀각",          "pricePerUnit": 1500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "황태채",            "pricePerUnit": 1200.0, "unit": "g",    "unitSize": 100.0},
    {"name": "치자단무지",        "pricePerUnit": 300.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "오징어젓 무말랭이 무침", "pricePerUnit": 400.0, "unit": "g", "unitSize": 100.0},
    # ─────────────── A. 면/탄수화물 ───────────────
    {"name": "쌀",                "pricePerUnit": 200.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "비빔면",            "pricePerUnit": 300.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "생소면",            "pricePerUnit": 200.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "생칼국수",          "pricePerUnit": 250.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "스파게티면",        "pricePerUnit": 250.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "푸실리면",          "pricePerUnit": 250.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "우동면",            "pricePerUnit": 300.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "떡",                "pricePerUnit": 350.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "또띠아",            "pricePerUnit": 300.0,  "unit": "장",   "unitSize": 1.0},
    {"name": "호밀빵",            "pricePerUnit": 400.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "빵가루",            "pricePerUnit": 200.0,  "unit": "g",    "unitSize": 100.0},
    # ─────────────── A. 조미료/소스 ───────────────
    {"name": "고추기름",          "pricePerUnit": 500.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "고추장용 메주가루", "pricePerUnit": 500.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "김치 양념",         "pricePerUnit": 600.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "두반장",            "pricePerUnit": 600.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "마늘가루",          "pricePerUnit": 600.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "매실청",            "pricePerUnit": 200.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "머스타드",          "pricePerUnit": 150.0,  "unit": "큰술", "unitSize": 1.0},
    {"name": "메주",              "pricePerUnit": 400.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "바베큐 시즈닝",     "pricePerUnit": 800.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "복합조미료",        "pricePerUnit": 30.0,   "unit": "작은술","unitSize": 1.0},
    {"name": "사과식초",          "pricePerUnit": 200.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "생강청",            "pricePerUnit": 150.0,  "unit": "큰술", "unitSize": 1.0},
    {"name": "스위트칠리소스",    "pricePerUnit": 500.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "시판 쌈장",         "pricePerUnit": 350.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "올리브유",          "pricePerUnit": 500.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "옛날 참기름",       "pricePerUnit": 1500.0, "unit": "ml",   "unitSize": 100.0},
    {"name": "유기농 청국장",     "pricePerUnit": 600.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "유기농 코코넛오일", "pricePerUnit": 600.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "자일로스 설탕",     "pricePerUnit": 150.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "전통 된장",         "pricePerUnit": 800.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "초고추장",          "pricePerUnit": 400.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "춘장",              "pricePerUnit": 400.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "카놀라유",          "pricePerUnit": 150.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "칠리소스",          "pricePerUnit": 400.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "콩기름",            "pricePerUnit": 150.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "크림소스",          "pricePerUnit": 500.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "파마산 치즈",       "pricePerUnit": 2500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "파프리카 고춧가루", "pricePerUnit": 700.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "파슬리",            "pricePerUnit": 600.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "핫소스",            "pricePerUnit": 700.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "포도씨유",          "pricePerUnit": 300.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "피쉬소스",          "pricePerUnit": 500.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "허니머스타드 드레싱","pricePerUnit": 600.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "허브솔트",          "pricePerUnit": 500.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "흑후추 가루",       "pricePerUnit": 1200.0, "unit": "g",    "unitSize": 100.0},
    {"name": "액상 올리고당",     "pricePerUnit": 150.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "쌈장 분말",         "pricePerUnit": 500.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "저칼로리 케첩",     "pricePerUnit": 400.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "아몬드 크런치 땅콩버터", "pricePerUnit": 800.0, "unit": "g", "unitSize": 100.0},
    # ─────────────── A. 육수/국물 ───────────────
    {"name": "다시마 우린물",     "pricePerUnit": 50.0,   "unit": "ml",   "unitSize": 100.0},
    {"name": "만두 삶은 육수",    "pricePerUnit": 50.0,   "unit": "ml",   "unitSize": 100.0},
    {"name": "멸치다시마물",      "pricePerUnit": 50.0,   "unit": "ml",   "unitSize": 100.0},
    {"name": "멸치다시마티백",    "pricePerUnit": 500.0,  "unit": "개",   "unitSize": 1.0},
    {"name": "멸치 오븐구이",     "pricePerUnit": 1000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "멸치육수",          "pricePerUnit": 100.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "물",                "pricePerUnit": 0.0,    "unit": "ml",   "unitSize": 100.0},
    {"name": "사골국물",          "pricePerUnit": 500.0,  "unit": "ml",   "unitSize": 100.0},
    {"name": "시원한 생수",       "pricePerUnit": 0.0,    "unit": "ml",   "unitSize": 100.0},
    {"name": "쌀뜨물",            "pricePerUnit": 0.0,    "unit": "ml",   "unitSize": 100.0},
    {"name": "육수 or물",         "pricePerUnit": 100.0,  "unit": "ml",   "unitSize": 100.0},
    # ─────────────── A. 기타/특이 ───────────────
    {"name": "곤약",              "pricePerUnit": 300.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "견과류",            "pricePerUnit": 2500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "코코아파우더",      "pricePerUnit": 1000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "핫초코가루",        "pricePerUnit": 1000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "콩비지",            "pricePerUnit": 300.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "허니 오트밀 시리얼","pricePerUnit": 400.0,  "unit": "g",    "unitSize": 100.0},
    {"name": "바닐라에센스",      "pricePerUnit": 200.0,  "unit": "작은술","unitSize": 1.0},
    {"name": "미원",              "pricePerUnit": 30.0,   "unit": "작은술","unitSize": 1.0},
    {"name": "치킨스톡",          "pricePerUnit": 200.0,  "unit": "개",   "unitSize": 1.0},
    {"name": "월계수잎",          "pricePerUnit": 20.0,   "unit": "개",   "unitSize": 1.0},
    {"name": "호두",              "pricePerUnit": 2500.0, "unit": "g",    "unitSize": 100.0},
    {"name": "잣가루",            "pricePerUnit": 5000.0, "unit": "g",    "unitSize": 100.0},
    {"name": "양파가루",          "pricePerUnit": 500.0,  "unit": "g",    "unitSize": 100.0},
]

# 기존에 없는 항목만 추가
added = []
skipped = []
for entry in new_entries:
    if entry["name"] not in existing:
        prices.append(entry)
        existing.add(entry["name"])
        added.append(entry["name"])
    else:
        skipped.append(entry["name"])

# 저장
with open(PRICES_PATH, "w", encoding="utf-8") as f:
    json.dump(prices, f, ensure_ascii=False, indent=2)

print(f"추가됨: {len(added)}개")
print(f"이미 있음(스킵): {len(skipped)}개")
print()
print("추가된 항목:")
for n in added:
    print(f"  + {n}")
if skipped:
    print()
    print("스킵된 항목:")
    for n in skipped:
        print(f"  = {n}")
