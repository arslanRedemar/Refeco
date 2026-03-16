#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ReFeco 일주일치 식단 생성 알고리즘 시뮬레이터
seed_data.dart의 테스트 데이터 + recipes.json 기반으로
실제 GenerateMealPlan 알고리즘을 Python으로 재현
"""
import json, random, sys
from datetime import date, timedelta
from dataclasses import dataclass, field
from typing import Optional
from collections import defaultdict

sys.stdout.reconfigure(encoding='utf-8')

# ─────────────────────────────────────────────
# 1. 데이터 로드
# ─────────────────────────────────────────────
with open("C:/Users/broke/projects/refeco/assets/data/recipes.json", encoding="utf-8") as f:
    raw_recipes = json.load(f)

with open("C:/Users/broke/projects/refeco/assets/data/ingredients.json", encoding="utf-8") as f:
    raw_ingredients = json.load(f)

# ─────────────────────────────────────────────
# 2. 재료 DB 구성 (이름 → ID 매핑)
# ─────────────────────────────────────────────
name_to_id = {ing["name"]: ing["id"] for ing in raw_ingredients}

# ─────────────────────────────────────────────
# 3. 레시피 파싱 (seed_data.dart 로직 재현)
# ─────────────────────────────────────────────

SIDE_CATEGORIES = {"반찬", "무침/나물", "전/부침", "샐러드"}
DESSERT_CATEGORIES = {"빵", "떡/과자", "빵/과자", "음료", "간식"}

def infer_meal_types(tags):
    for tag in tags:
        if "간식" in tag or "snack" in tag.lower():
            return ["snack"]
    return ["breakfast", "lunch", "dinner"]

@dataclass
class Recipe:
    id: str
    name: str
    raw_category: str   # JSON 원본 카테고리
    tags: list
    ingredients: list   # [{"name": ..., "amount": ...}]
    # 계산 필드
    meal_types: list = field(default_factory=list)
    is_side: bool = False
    ingredient_ids: set = field(default_factory=set)

recipes = []
for r in raw_recipes:
    recipe = Recipe(
        id=r["id"],
        name=r["title"],
        raw_category=r["category"],
        tags=r.get("tags", []),
        ingredients=r.get("ingredients", []),
    )
    recipe.meal_types = infer_meal_types(recipe.tags)
    recipe.is_side = recipe.raw_category in SIDE_CATEGORIES
    # 냉장고 매칭용: 재료명 → ingredientId 변환
    recipe.ingredient_ids = {
        name_to_id[ing["name"]]
        for ing in recipe.ingredients
        if ing["name"] in name_to_id
    }
    recipes.append(recipe)

# ─────────────────────────────────────────────
# 4. 시드 냉장고 재료 (seed_data.dart 기준)
# ─────────────────────────────────────────────
today = date.today()

fridge_ingredient_names = [
    "계란", "돼지고기", "닭가슴살", "배추", "두부", "양파", "당근", "우유",
    "대파", "마늘", "간장", "된장", "고추장", "참기름", "고등어", "김치",
    "쌀", "감자", "애호박", "버섯",
]
fridge_ids = {name_to_id[n] for n in fridge_ingredient_names if n in name_to_id}

print(f"=== 냉장고 재료 ({len(fridge_ids)}개) ===")
for n in fridge_ingredient_names:
    print(f"  - {n}")

# ─────────────────────────────────────────────
# 5. 남은음식 (seed_data.dart 기준)
# ─────────────────────────────────────────────
@dataclass
class Leftover:
    id: str
    name: str
    quantity: float
    unit: str
    expires_in_days: int   # 오늘 기준 유통기한 남은 일수

leftovers = [
    Leftover("lo1", "김치찌개", 2.0, "인분", 3),
    Leftover("lo2", "계란말이", 1.0, "개",   2),
    Leftover("lo3", "시금치나물", 1.0, "인분", 2),
    Leftover("lo4", "감자조림", 1.5, "인분", 3),
    Leftover("lo5", "불고기", 1.0, "인분",   2),
    Leftover("lo6", "밥", 2.0, "공기",       1),
    Leftover("lo7", "된장국", 1.0, "인분",   1),
]

print(f"\n=== 남은음식 ({len(leftovers)}개) ===")
for lo in leftovers:
    print(f"  - {lo.name} ({lo.quantity}{lo.unit}, {lo.expires_in_days}일 후 만료)")

# ─────────────────────────────────────────────
# 6. 건강 프로파일 (seed_data.dart 기준)
# ─────────────────────────────────────────────
# 30세, 남성, 70kg, 175cm, moderate activity
# TDEE: 10*70 + 6.25*175 - 5*30 + 5 = 700 + 1093.75 - 150 + 5 = 1648.75 * 1.55 ≈ 2555 kcal

TDEE = 2555.0
print(f"\n=== 건강 프로파일 ===")
print(f"  30세 남성, 70kg, 175cm, moderate activity")
print(f"  추정 TDEE: {TDEE:.0f} kcal")

# ─────────────────────────────────────────────
# 7. 매칭 스코어 계산 (_calcMatchingScore 재현)
# ─────────────────────────────────────────────
def calc_matching_score(recipe: Recipe, fridge: set) -> float:
    """필수 60% + 선택 40% 가중치"""
    # 이 시뮬레이션에서는 모든 재료를 필수로 취급 (isOptional=false로 시딩됨)
    ing_ids = recipe.ingredient_ids
    if not ing_ids:
        return 0.5  # 재료 정보 없으면 중간값
    matched = len(ing_ids & fridge)
    total = len(ing_ids)
    return (matched / total) * 0.6 + 0.4  # 선택재료 없으므로 +0.4 고정

# ─────────────────────────────────────────────
# 8. 남은음식 최대 사용 횟수 (_leftoverMaxUses 재현)
# ─────────────────────────────────────────────
def leftover_max_uses(lo: Leftover) -> int:
    if lo.unit == "인분":
        return max(1, min(30, int(lo.quantity + 0.999)))
    return 1

# ─────────────────────────────────────────────
# 9. 메인 생성 알고리즘 (GenerateMealPlan 재현)
# ─────────────────────────────────────────────

HARD_EXCLUDE = 7    # 같은 끼니에서 최근 N일 제외
SOFT_EXCLUDE = 3    # 완화 시 N일
NOISE_MAG   = 0.18  # 랜덤 노이즈 크기
SIDE_COUNT  = 2     # 끼니당 반찬 수
CANDIDATE_POOL = 50 # 후보 풀 크기
MEAL_TYPES = ["breakfast", "lunch", "dinner"]
START_DATE = today
END_DATE = today + timedelta(days=6)  # 7일

rng = random.Random(42)  # 재현 가능한 시드

# 끼니별 최근 사용 추적 (다양성 보장)
recent_by_meal: dict = defaultdict(list)   # mealType → [recipeId, ...]
side_recent: list = []                      # 반찬 최근 사용

# 남은음식 사용 횟수
leftover_usage: dict = defaultdict(int)

# 생성된 식단 엔트리
entries = []  # {"date", "meal_type", "role", "name", "category", "matching_score", "note"}

# 주요리 후보 풀
main_recipes = [r for r in recipes if not r.is_side and "snack" not in r.meal_types]
side_recipes  = [r for r in recipes if r.is_side]

print(f"\n=== 레시피 풀 ===")
print(f"  주요리 후보: {len(main_recipes)}개")
print(f"  반찬 후보: {len(side_recipes)}개")
print()

# ─────────────────────────────────────────────
# 날짜 순회
# ─────────────────────────────────────────────
current = START_DATE
day_num = 0

print("=" * 70)
print("  일주일치 식단 생성 시뮬레이션")
print("=" * 70)

while current <= END_DATE:
    day_num += 1
    today_used = set()       # 당일 사용 레시피 ID
    today_side_ids = set()   # 당일 반찬 ID

    print(f"\n【 {current.strftime('%Y-%m-%d')} ({['월','화','수','목','금','토','일'][current.weekday()]}요일) 】")

    for meal_type in MEAL_TYPES:
        meal_label = {"breakfast": "아침", "lunch": "점심", "dinner": "저녁"}[meal_type]

        # ──────────────────────────────────────
        # [주요리 선택]
        # ──────────────────────────────────────
        type_recent = recent_by_meal[meal_type]

        # 1) 매칭 스코어 계산
        scored = []
        for r in main_recipes:
            if meal_type not in r.meal_types:
                continue
            ms = calc_matching_score(r, fridge_ids)
            scored.append((r, ms))

        # 2) 후보 풀 제한
        scored.sort(key=lambda x: -x[1])
        scored = scored[:CANDIDATE_POOL]

        # 3) 하드 제외 (당일 중복 + 최근 N일)
        hard_excluded = set(type_recent[:HARD_EXCLUDE]) | today_used
        candidates = [(r, ms) for r, ms in scored if r.id not in hard_excluded]

        # 4) 완화: 부족하면 SOFT_EXCLUDE
        if len(candidates) < 3:
            soft_excluded = set(type_recent[:SOFT_EXCLUDE]) | today_used
            candidates = [(r, ms) for r, ms in scored if r.id not in soft_excluded]

        # 5) 최후 폴백
        if not candidates:
            candidates = list(scored)

        # 6) 랜덤 노이즈 + 정렬
        with_noise = []
        for r, ms in candidates:
            noise = (rng.random() * 2 - 1) * NOISE_MAG
            with_noise.append((r, min(1.0, max(0.0, ms + noise))))

        with_noise.sort(key=lambda x: -x[1])
        best_recipe, best_score = with_noise[0]

        # 7) 추적 업데이트
        type_recent.insert(0, best_recipe.id)
        if len(type_recent) > 14:
            type_recent.pop()
        today_used.add(best_recipe.id)

        # 8) 냉장고 매칭 재료 분석 (상세 보고용)
        matched_ings = [
            ing["name"] for ing in best_recipe.ingredients
            if ing["name"] in name_to_id and name_to_id[ing["name"]] in fridge_ids
        ]
        all_ings = [ing["name"] for ing in best_recipe.ingredients]
        match_ratio = len([i for i in all_ings if i in fridge_ingredient_names]) / max(len(all_ings), 1)

        entry = {
            "date": current,
            "meal_type": meal_label,
            "role": "주요리",
            "name": best_recipe.name,
            "category": best_recipe.raw_category,
            "matching_score": best_score,
            "matched_ings": matched_ings,
            "match_ratio": match_ratio,
        }
        entries.append(entry)

        print(f"\n  ▶ {meal_label} - 주요리")
        print(f"    📋 {best_recipe.name} [{best_recipe.raw_category}]")
        print(f"    🏆 매칭스코어: {best_score:.3f} (냉장고재료 {len(matched_ings)}/{len(all_ings)}개)")
        if matched_ings:
            print(f"    ✅ 냉장고 재료 활용: {', '.join(matched_ings[:5])}")
        non_fridge = [i for i in all_ings if i not in fridge_ingredient_names]
        if non_fridge:
            print(f"    🛒 추가구매 필요: {', '.join(non_fridge[:4])}")

        # ──────────────────────────────────────
        # [반찬 선택] (sideCount=2)
        # ──────────────────────────────────────
        remaining = SIDE_COUNT

        # Phase A: 남은음식으로 먼저 채우기 (유통기한 임박순)
        sorted_leftovers = sorted(leftovers, key=lambda lo: lo.expires_in_days)

        # 당일 주요리 이름 (주요리-반찬 이름 중복 방지)
        today_main_names = {e["name"] for e in entries if e["date"] == current and e["role"] == "주요리"}

        for lo in sorted_leftovers:
            if remaining <= 0:
                break
            if lo.id in today_side_ids:
                continue
            if lo.name in today_main_names:
                continue
            max_uses = leftover_max_uses(lo)
            if leftover_usage[lo.id] >= max_uses:
                continue

            leftover_usage[lo.id] += 1
            today_side_ids.add(lo.id)
            remaining -= 1

            entry = {
                "date": current,
                "meal_type": meal_label,
                "role": "반찬(남은음식)",
                "name": lo.name,
                "category": "남은음식",
                "matching_score": 1.0,
                "matched_ings": [],
                "match_ratio": 1.0,
                "leftover_info": f"{lo.quantity}{lo.unit}, {lo.expires_in_days}일후만료 (사용{leftover_usage[lo.id]}/{max_uses}회)",
            }
            entries.append(entry)
            print(f"    🍱 반찬1(남은음식): {lo.name} [{lo.quantity}{lo.unit}, {lo.expires_in_days}일후만료]")

        # Phase B: 레시피 반찬으로 나머지 채우기
        for side_slot in range(remaining):
            # 하드 제외: 최근 반찬 + 당일 반찬 + 당일 주요리
            side_excluded = set(side_recent[:HARD_EXCLUDE]) | today_side_ids | today_used

            side_candidates = [r for r in side_recipes if r.id not in side_excluded]

            if not side_candidates:
                side_candidates = [r for r in side_recipes
                                   if r.id not in today_side_ids and r.id not in today_used]
            if not side_candidates:
                break

            # 매칭 스코어
            side_scored = []
            for r in side_candidates:
                ms = calc_matching_score(r, fridge_ids)
                noise = (rng.random() * 2 - 1) * NOISE_MAG
                side_scored.append((r, min(1.0, max(0.0, ms + noise))))

            side_scored.sort(key=lambda x: -x[1])
            chosen, chosen_score = side_scored[0]

            # 추적
            side_recent.insert(0, chosen.id)
            if len(side_recent) > 14:
                side_recent.pop()
            today_side_ids.add(chosen.id)

            side_matched = [ing["name"] for ing in chosen.ingredients
                           if ing["name"] in fridge_ingredient_names]

            slot_label = f"반찬{SIDE_COUNT - remaining + side_slot + 1}"
            entry = {
                "date": current,
                "meal_type": meal_label,
                "role": f"{slot_label}(레시피)",
                "name": chosen.name,
                "category": chosen.raw_category,
                "matching_score": chosen_score,
                "matched_ings": side_matched,
                "match_ratio": len(side_matched)/max(len(chosen.ingredients),1),
            }
            entries.append(entry)
            print(f"    🥗 {slot_label}(레시피): {chosen.name} [{chosen.raw_category}]")
            if side_matched:
                print(f"       냉장고재료: {', '.join(side_matched[:3])}")

    current += timedelta(days=1)

# ─────────────────────────────────────────────
# 10. 요약 보고서
# ─────────────────────────────────────────────
print("\n" + "=" * 70)
print("  📊 식단 요약 분석")
print("=" * 70)

# 일주일 전체 식단 표
print("\n[전체 식단표]")
print(f"{'날짜':<12}{'끼니':<6}{'역할':<14}{'메뉴':<25}{'카테고리':<12}")
print("-" * 75)

d = START_DATE
for _ in range(7):
    day_entries = [e for e in entries if e["date"] == d]
    day_str = d.strftime("%m/%d(") + ['월','화','수','목','금','토','일'][d.weekday()] + ")"
    for i, e in enumerate(day_entries):
        prefix = day_str if i == 0 else " " * 9
        name_trunc = e["name"][:12] + ".." if len(e["name"]) > 12 else e["name"]
        print(f"{prefix:<12}{e['meal_type']:<6}{e['role']:<14}{name_trunc:<25}{e['category']:<12}")
    print()
    d += timedelta(days=1)

# 카테고리 분포
print("\n[주요리 카테고리 분포]")
from collections import Counter
main_entries = [e for e in entries if e["role"] == "주요리"]
cat_counts = Counter(e["category"] for e in main_entries)
for cat, cnt in cat_counts.most_common():
    bar = "█" * cnt
    print(f"  {cat:<12}: {bar} ({cnt}회)")

# 남은음식 소진 현황
print("\n[남은음식 소진 현황]")
for lo in leftovers:
    used = leftover_usage[lo.id]
    max_u = leftover_max_uses(lo)
    status = "✅소진" if used >= max_u else f"잔여{max_u-used}회"
    print(f"  {lo.name:<10}: {used}/{max_u}회 사용 → {status}")

# 냉장고 재료 활용 통계
print("\n[냉장고 재료별 활용도]")
ing_usage = Counter()
for e in main_entries:
    for ing in e.get("matched_ings", []):
        ing_usage[ing] += 1

for ing, cnt in ing_usage.most_common(10):
    bar = "█" * cnt
    print(f"  {ing:<10}: {bar} ({cnt}회)")

# 평균 매칭 스코어
avg_score = sum(e["matching_score"] for e in main_entries) / len(main_entries)
print(f"\n[평균 냉장고 매칭 스코어] {avg_score:.3f} ({avg_score*100:.1f}%)")

# 반복 메뉴 체크
print("\n[메뉴 반복 현황]")
name_counts = Counter(e["name"] for e in entries if e["role"] == "주요리")
repeated = {n: c for n, c in name_counts.items() if c > 1}
if repeated:
    for n, c in repeated.items():
        print(f"  ⚠ {n}: {c}회 등장")
else:
    print("  ✅ 주요리 반복 없음")

print("\n생성 완료!")
