#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
ReFeco 식단 조합 경우의 수 분석
현재 레시피 수와 증가에 따른 조합 규모 계산
"""
import json, sys, math
from functools import reduce

sys.stdout.reconfigure(encoding='utf-8')

# ─────────────────────────────────────────────
# 데이터 로드
# ─────────────────────────────────────────────
with open("C:/Users/broke/projects/refeco/assets/data/recipes.json", encoding="utf-8") as f:
    raw_recipes = json.load(f)

SIDE_CATEGORIES  = {"반찬", "무침/나물", "전/부침", "샐러드"}
DESSERT_CATEGORIES = {"빵", "떡/과자", "빵/과자", "음료", "간식"}

N_MAIN = sum(1 for r in raw_recipes
             if r["category"] not in SIDE_CATEGORIES
             and r["category"] not in DESSERT_CATEGORIES
             and "간식" not in r.get("tags", []))
N_SIDE = sum(1 for r in raw_recipes if r["category"] in SIDE_CATEGORIES)
N_ALL  = len(raw_recipes)

print("=" * 70)
print("  ReFeco 식단 조합 경우의 수 분석")
print("=" * 70)
print(f"\n📌 현재 레시피 현황")
print(f"  총 레시피: {N_ALL}개")
print(f"  주요리 후보: {N_MAIN}개")
print(f"  반찬 후보: {N_SIDE}개")

# ─────────────────────────────────────────────
# 수학적 모델 정의
# ─────────────────────────────────────────────
#
# ▶ 알고리즘 제약 조건 (실제 코드 기준):
#   [주요리]
#   - 아침/점심/저녁 끼니별로 독립 추적 (14개 최근 기록)
#   - 하드 제외: 같은 끼니에서 최근 7일 사용 메뉴 제외
#   - 당일 제약: todayUsed — 당일 이미 쓴 레시피 제외
#
#   [반찬]
#   - 최근 7일 반찬 제외 + 당일 반찬 중복 제외
#   - 남은음식 우선 배치 (레시피 반찬 슬롯 줄임)
#
# ▶ 계산 모델 (3가지 엄밀도)
#
# [모델 A] 끼니 완전 독립 (당일 교차 제약 없음)
#   - 각 끼니를 7일간 중복 없이 선택 = 순열 P(N, 7)
#   - 총 주요리 = P(N,7)^3
#   - 가장 단순한 상한 추정
#
# [모델 B] 당일 교차 중복 방지 (todayUsed)
#   - 같은 날 아침/점심/저녁이 서로 달라야 함
#   - Day d의 3끼: N(d)×(N(d)-1)×(N(d)-2)
#     단 N(d) = N - (d-1) [끼니별 이전 사용 누적]
#   - 총 주요리 = ∏_{d=1}^{7} P(N - 3(d-1), 3) [1끼니씩 묶어 순열]
#     = P(N,3) × P(N-3,3) × P(N-6,3) × ... × P(N-18,3)
#
# [모델 C] 끼니별 독립 + 당일 교차 방지 통합
#   - 실제 알고리즘 가장 근사
#   - 아침: P(N, 7) — 7일간 중복 없이
#   - 점심: 아침 선택과 독립, P(N, 7), 단 동일 날짜 아침 제외 → 근사 P(N-1, 7)
#   - 저녁: 동일 날짜 아침/점심 제외 → 근사 P(N-2, 7)
#   - 정확한 계산: 날짜별로 상태 추적 필요 (아래에서 계산)
#
# ─────────────────────────────────────────────

def P(n, r):
    """순열 P(n, r) = n! / (n-r)!"""
    if n < r or n < 0:
        return 0
    result = 1
    for i in range(r):
        result *= (n - i)
    return result

def sci(n):
    """큰 숫자를 과학적 표기로"""
    if n == 0:
        return "0"
    exp = int(math.log10(n))
    mantissa = n / (10 ** exp)
    return f"{mantissa:.3f} × 10^{exp}"

def digits(n):
    """자릿수"""
    if n == 0: return 1
    return int(math.log10(n)) + 1

# ─────────────────────────────────────────────
# 모델 A: 끼니 완전 독립
# ─────────────────────────────────────────────
print("\n" + "─" * 70)
print("  📐 모델 A — 끼니 완전 독립 (당일 교차 제약 없음)")
print("─" * 70)
print("  공식: P(N_main, 7)³ × P(N_side, 7×6×2)")
print("  → 아침 7일 순열 × 점심 7일 순열 × 저녁 7일 순열 (독립)")

p_main_7 = P(N_MAIN, 7)
main_A = p_main_7 ** 3
print(f"\n  P({N_MAIN}, 7) = {sci(p_main_7)}")
print(f"  주요리 경우의 수 = P({N_MAIN},7)³ = {sci(main_A)}")
print(f"                  ≈ {sci(main_A)} ({digits(main_A)}자리)")

# 반찬: 하루 3끼×2 = 6슬롯, 7일 → 총 42슬롯, 당일 내 6개 중복 없음
# 단순화: 하루 6개 반찬을 123개에서 순서 있게 선택 = P(123, 6), 7일 독립
p_side_day = P(N_SIDE, 6)   # 하루 6개 반찬 (3끼 × 2개)
side_A = p_side_day ** 7    # 7일 독립
print(f"\n  P({N_SIDE}, 6) = {sci(p_side_day)} (하루 반찬 6개)")
print(f"  반찬 경우의 수 = P({N_SIDE},6)^7 = {sci(side_A)}")

total_A = main_A * side_A
print(f"\n  ★ 총 경우의 수 (모델 A) = {sci(total_A)} ({digits(total_A)}자리)")

# ─────────────────────────────────────────────
# 모델 B: 당일 교차 중복 방지
# ─────────────────────────────────────────────
print("\n" + "─" * 70)
print("  📐 모델 B — 당일 교차 중복 방지 (끼니별 하드 제외 없음)")
print("─" * 70)
print("  공식: ∏_{d=1}^{7} P(N - 3(d-1), 3)")
print("  → 날짜마다 3끼 선택 시 이전 날 쓴 레시피 제외")
print("  → Day1: P(N,3), Day2: P(N-3,3), ..., Day7: P(N-18,3)")

main_B = 1
steps = []
for d in range(7):
    available = N_MAIN - 3 * d
    p3 = P(available, 3)
    main_B *= p3
    steps.append(f"Day{d+1}: P({available},3)={sci(p3)}")

for s in steps:
    print(f"    {s}")

print(f"\n  주요리 경우의 수 (모델 B) = {sci(main_B)} ({digits(main_B)}자리)")

total_B = main_B * side_A
print(f"  ★ 총 경우의 수 (모델 B) = {sci(total_B)} ({digits(total_B)}자리)")

# ─────────────────────────────────────────────
# 모델 C: 실제 알고리즘 재현 (끼니별 독립 + 당일 교차 방지)
# ─────────────────────────────────────────────
print("\n" + "─" * 70)
print("  📐 모델 C — 실제 알고리즘 (끼니별 7일 하드제외 + 당일 교차방지)")
print("─" * 70)
print("  - 아침: N개에서 7일간 순열 = P(N, 7)")
print("  - 점심: 매일 당일 아침 제외 → ≈ P(N-1, 7)")
print("  - 저녁: 매일 당일 아침+점심 제외 → ≈ P(N-2, 7)")
print("  ※ 하드제외가 끼니별 독립이라 아침/점심/저녁 7일 풀이 다름")

# 더 정확한 계산: 날짜별로 각 끼니가 얼마나 줄어드는지
# 아침: 7일간 중복 없이 선택 → P(N_MAIN, 7)
# 점심: 각 날 아침에서 1개 빠짐 → 정확히는 복잡
# 근사: 아침 P(N,7), 점심 P(N-1,7), 저녁 P(N-2,7)
p_morning  = P(N_MAIN, 7)
p_lunch    = P(N_MAIN - 1, 7)
p_dinner   = P(N_MAIN - 2, 7)
main_C = p_morning * p_lunch * p_dinner

print(f"\n  아침  P({N_MAIN},   7) = {sci(p_morning)}")
print(f"  점심  P({N_MAIN-1}, 7) = {sci(p_lunch)}")
print(f"  저녁  P({N_MAIN-2}, 7) = {sci(p_dinner)}")
print(f"\n  주요리 경우의 수 (모델 C) = {sci(main_C)} ({digits(main_C)}자리)")

# 반찬 (당일 반찬 중복 제외 + 최근 7일 반찬 제외)
# 7일 × 3끼 × 2반찬 = 42슬롯
# 실제로는 남은음식 우선으로 초반에 줄어듦 (시드 기준 7개 남은음식)
# 남은음식 소진 후 순수 레시피 반찬 = 42 - 7(남은음식) = 35슬롯
# 반찬 하드제외: 당일 6개 반찬 중복 없음 + 최근 7일 반찬 누적 제외
# 1일차: P(123, 6)
# 2일차: P(123-6, 6) = P(117, 6)
# 3일차: P(111, 6)... 하지만 7일 후 슬롯 초기화 시작
# 실제로 7일 × 6 = 42슬롯이므로 Pool 123이면:
# 정확 계산: ∏ P(123 - min(6d, 42), 6) for d=0..6
side_exact = 1
side_steps = []
for d in range(7):
    avail = N_SIDE - 6 * d   # 누적 사용된 반찬 빼기 (7일 내 모두 다르다면)
    if avail < 6:
        avail = N_SIDE // 2   # 폴백: 풀이 너무 줄면 절반 복원 (실제 알고리즘 완화 동작)
    p6 = P(avail, 6)
    side_exact *= p6
    side_steps.append(f"Day{d+1}: P({avail},6)={sci(p6)}")

for s in side_steps:
    print(f"    {s}")

total_C = main_C * side_exact
print(f"\n  반찬 경우의 수 (모델 C) = {sci(side_exact)}")
print(f"  ★ 총 경우의 수 (모델 C) = {sci(total_C)} ({digits(total_C)}자리)")

# ─────────────────────────────────────────────
# 레시피 수 증가에 따른 경우의 수 변화 표
# ─────────────────────────────────────────────
print("\n" + "─" * 70)
print("  📈 레시피 수 증가에 따른 주요리 조합 경우의 수 (모델 C 기준)")
print("─" * 70)
print(f"\n  {'주요리 수':>8} {'반찬 수':>7} {'주요리 경우의 수':>28} {'총 경우의 수':>28} {'실용 다양성 지수':>16}")
print("  " + "-" * 95)

# 현재: 226 주요리, 123 반찬 → 합계 351개
# 증가 시나리오: 100, 200, 300(현재), 500, 1000, 2000, 5000, 10000
scenarios = [
    (50,  25),
    (100, 50),
    (150, 75),
    (226, 123),   # 현재
    (300, 150),
    (500, 250),
    (1000, 500),
    (2000, 1000),
    (5000, 2500),
    (10000, 5000),
]

for n_main, n_side in scenarios:
    # 주요리 (모델 C)
    pm  = P(n_main, 7)
    pl  = P(max(n_main - 1, 7), 7)
    pd  = P(max(n_main - 2, 7), 7)
    m_c = pm * pl * pd

    # 반찬
    s_c = 1
    for d in range(7):
        avail = n_side - 6 * d
        if avail < 6:
            avail = max(n_side // 2, 6)
        s_c *= P(avail, 6)

    total = m_c * s_c

    # 실용 다양성 지수: 7일 연속 주요리 완전 비중복 가능 여부
    # = 21개 슬롯에서 전체 중복 없이 선택 가능한가?
    # 조건: n_main >= 7 (각 끼니 7일 고유), n_side >= 6 (하루 6반찬 고유)
    diverse = "✅ 완전 비중복 가능" if n_main >= 21 else "⚠ 21개 미만 주의"

    marker = " ← 현재" if n_main == 226 else ""
    print(f"  {n_main:>8,} {n_side:>7,} {sci(m_c):>28} {sci(total):>28}  {diverse}{marker}")

# ─────────────────────────────────────────────
# 실용적 관점: 몇 개 레시피가 있어야 7일 완전 비중복?
# ─────────────────────────────────────────────
print("\n" + "─" * 70)
print("  🎯 실용적 비중복 달성 조건")
print("─" * 70)

print("""
  [7일 완전 비중복 기준]
  ─────────────────────────────────────────────────────────────
  끼니별 독립 모델 (현재 알고리즘):
    • 아침: 7일간 같은 메뉴 금지 → 최소 7개 주요리 필요
    • 점심: 최소 7개 (아침과 독립)
    • 저녁: 최소 7개 (독립)
    → 이론적 최소: 주요리 7개 (끼니 간 공유 허용)
    → 실질적 추천: 21개+ (모든 21끼 완전 다른 메뉴)

  날짜 전체 교차 중복 방지 모델:
    • 하루 3끼가 모두 달라야 함
    → Day1: 3개 소비, Day2: 3개 소비 (총 다른 것)
    → 최소 21개 주요리 필요 (7일 × 3끼)
    → 현재 226개: 10.8배 여유

  반찬 비중복:
    • 하루 6개 반찬 (3끼 × 2개), 7일
    → 7일 완전 비중복: 42개 반찬 필요
    → 현재 123개: 2.9배 여유
  ─────────────────────────────────────────────────────────────
""")

# ─────────────────────────────────────────────
# 레시피별 순수 주요리 경우의 수 상세 표
# ─────────────────────────────────────────────
print("─" * 70)
print("  📊 주요리만 경우의 수 상세 (모델 A vs B vs C 비교)")
print("─" * 70)
print(f"\n  {'N':>6} {'모델A P(N,7)³':>28} {'모델B ∏P(N-3d,3)':>28} {'모델C P×P(N-1)×P(N-2)':>30}")
print("  " + "-" * 97)

compare_ns = [50, 100, 150, 226, 300, 500, 1000]
for n in compare_ns:
    # A
    a = P(n, 7) ** 3
    # B
    b = 1
    for d in range(7):
        b *= P(n - 3*d, 3)
    # C
    c = P(n, 7) * P(max(n-1, 7), 7) * P(max(n-2, 7), 7)

    marker = " ←현재" if n == 226 else ""
    print(f"  {n:>6,} {sci(a):>28} {sci(b):>28} {sci(c):>30}{marker}")

# ─────────────────────────────────────────────
# 현재 알고리즘 다양성 병목 분석
# ─────────────────────────────────────────────
print("\n" + "─" * 70)
print("  🔍 현재 레시피 226개 기준 다양성 병목 분석")
print("─" * 70)
print(f"""
  시뮬레이션 결과 3회 반복된 메뉴의 실제 원인:

  1. 상위 매칭 스코어 집중
     - 양파+대파+간장 조합을 포함한 레시피가 상위권 점령
     - 매칭 스코어가 0.8~1.0에 집중 (실질 경쟁 후보 줄어듦)

  2. ±0.18 노이즈의 한계
     - 스코어 차이가 노이즈보다 크면 항상 같은 레시피 선택
     - 예: 스코어 0.95 레시피 vs 0.6 레시피 → 노이즈가 역전 불가

  3. 볶음 카테고리 쏠림 (226개 중 57개 = 25%)
     - 매칭 스코어 상위는 대부분 볶음/덮밥 카테고리

  실제 경쟁 레시피 풀 (매칭 스코어 기준):
""")

# 실제 매칭 스코어 분포 계산
with open("C:/Users/broke/projects/refeco/assets/data/ingredients.json", encoding="utf-8") as f:
    raw_ings = json.load(f)
name_to_id = {i["name"]: i["id"] for i in raw_ings}

fridge_names = {"계란","돼지고기","닭가슴살","배추","두부","양파","당근","우유","대파","마늘","간장","된장","고추장","참기름","고등어","김치","쌀","감자","애호박","버섯"}
fridge_ids = {name_to_id[n] for n in fridge_names if n in name_to_id}

scores = []
for r in raw_recipes:
    if r["category"] in SIDE_CATEGORIES or r["category"] in DESSERT_CATEGORIES:
        continue
    if "간식" in r.get("tags", []):
        continue
    ing_ids = {name_to_id[i["name"]] for i in r["ingredients"] if i["name"] in name_to_id}
    if not ing_ids:
        ms = 0.5
    else:
        matched = len(ing_ids & fridge_ids)
        ms = (matched / len(ing_ids)) * 0.6 + 0.4
    scores.append((r["title"], ms, len(r["ingredients"])))

scores.sort(key=lambda x: -x[1])

# 스코어 구간 분포
buckets = [0] * 6  # 0.4-0.5, 0.5-0.6, 0.6-0.7, 0.7-0.8, 0.8-0.9, 0.9-1.0
for _, ms, _ in scores:
    idx = min(int((ms - 0.4) / 0.1), 5)
    if idx >= 0:
        buckets[idx] += 1

print(f"  {'스코어 구간':<12} {'레시피 수':>10} {'비율':>8} {'시각화'}")
print("  " + "-" * 55)
labels = ["0.4~0.5","0.5~0.6","0.6~0.7","0.7~0.8","0.8~0.9","0.9~1.0"]
for i, (lbl, cnt) in enumerate(zip(labels, buckets)):
    ratio = cnt / len(scores)
    bar = "█" * int(ratio * 40)
    cumul = sum(buckets[i:])
    print(f"  {lbl:<12} {cnt:>10} {ratio:>7.1%} {bar}  (이상 누적: {cumul}개)")

print(f"\n  노이즈 ±0.18 경계 내 후보 (스코어 0.72+ 레시피 = 노이즈로 역전 불가)")
high_score_count = sum(1 for _, ms, _ in scores if ms >= 0.72)
print(f"  → {high_score_count}개 레시피가 스코어 0.72 이상 (전체의 {high_score_count/len(scores):.0%})")
print(f"  → 이 {high_score_count}개끼리만 실질 경쟁 → 실제 다양성 풀 = {high_score_count}개")

print(f"""
  ┌─────────────────────────────────────────────────────────────┐
  │  이론상 경우의 수: 수십억억 단위 (천문학적)                      │
  │  실제 경쟁 풀: ~{high_score_count}개 (매칭 스코어 0.72+)              │
  │  → 실질 다양성은 이론의 {high_score_count/N_MAIN:.0%} 수준                       │
  └─────────────────────────────────────────────────────────────┘
""")

print("─" * 70)
print("  📌 레시피 수 증가 효과 요약")
print("─" * 70)
print(f"""
  현재 {N_MAIN}개:
    - 이론적 경우의 수: {sci(P(N_MAIN,7)**3)} ({digits(P(N_MAIN,7)**3)}자리)
    - 실질 경쟁 풀: ~{high_score_count}개 (매칭 0.72+)
    - 7일 비중복 여유: {N_MAIN // 7}배 (주요리 기준)

  레시피 수를 2배(452개)로 늘리면:
    - 이론 경우의 수: {sci(P(N_MAIN*2,7)**3)} ({digits(P(N_MAIN*2,7)**3)}자리)
    - 증가율: {P(N_MAIN*2,7)**3 / P(N_MAIN,7)**3:.1f}배 (≈8배)

  레시피 수를 10배(2,260개)로 늘리면:
    - 이론 경우의 수: {sci(P(N_MAIN*10,7)**3)} ({digits(P(N_MAIN*10,7)**3)}자리)
    - 증가율: {P(N_MAIN*10,7)**3 / P(N_MAIN,7)**3:.0f}배

  ※ 단순 레시피 수 증가보다 매칭 스코어 분산이 더 중요
     → 냉장고 재료가 다양해지면 경쟁 풀이 자연스럽게 확대됨
""")
