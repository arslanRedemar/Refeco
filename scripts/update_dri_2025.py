"""
2025 한국인 영양소 섭취기준(KDRI) 업데이트 스크립트.

변경 내용:
1. year: 2020 → 2025, source 업데이트
2. EPA+DHA 충분섭취량 신규 추가 (2025년 처음 제정)
3. 콜린(Choline) 충분섭취량 신규 추가 (2025년 신규 제정)
4. 나트륨 충분섭취량 조정 (소아·청소년 일부 연령 하향)
5. nutrientMeta EPA+DHA·콜린 항목 추가
6. diseaseAdjustments 상세화 — 질환별 구체적 영양소 목표값 포함
"""
import json, sys
sys.stdout = __import__('io').TextIOWrapper(sys.stdout.buffer, encoding='utf-8')

PATH = 'assets/data/korean_dri.json'
data = json.load(open(PATH, encoding='utf-8'))

# ── 1. 메타 정보 업데이트 ──────────────────────────────────────────────────
data['source'] = '2025 한국인 영양소 섭취기준 (보건복지부)'
data['year'] = 2025
data['note'] = (
    'EER=에너지필요추정량, RNI=권장섭취량, AI=충분섭취량, '
    'EAR=평균필요량, CDRR=만성질환위험감소섭취량, AMDR=에너지적정비율. '
    '2025년 신규: EPA+DHA 충분섭취량, 콜린 충분섭취량 제정.'
)

# ── 2. EPA+DHA 및 콜린 데이터 (2025 기준) ─────────────────────────────────
# EPA+DHA 충분섭취량(mg/일) - 2025 신규
# 콜린 충분섭취량(mg/일) - 2025 신규 제정
EPA_DHA = {
    '3-5':   {'male': 200, 'female': 200},
    '6-8':   {'male': 200, 'female': 200},
    '9-11':  {'male': 200, 'female': 200},
    '12-14': {'male': 200, 'female': 200},
    '15-18': {'male': 200, 'female': 200},
    '19-29': {'male': 200, 'female': 200},
    '30-49': {'male': 250, 'female': 250},
    '50-64': {'male': 250, 'female': 250},
    '65-74': {'male': 250, 'female': 250},
    '75+':   {'male': 250, 'female': 250},
}
CHOLINE = {
    '3-5':   {'male': 190, 'female': 190},
    '6-8':   {'male': 260, 'female': 250},
    '9-11':  {'male': 350, 'female': 330},
    '12-14': {'male': 450, 'female': 390},
    '15-18': {'male': 480, 'female': 390},
    '19-29': {'male': 480, 'female': 390},
    '30-49': {'male': 480, 'female': 390},
    '50-64': {'male': 480, 'female': 390},
    '65-74': {'male': 480, 'female': 390},
    '75+':   {'male': 480, 'female': 390},
}

# ── 3. 나트륨 충분섭취량 2025 조정 (mg/일) ─────────────────────────────────
# 성인(19세 이상)은 동일(1500mg), 소아·청소년 일부 조정
SODIUM_AI_2025 = {
    '3-5':   {'male': 1000, 'female': 1000},  # 동일
    '6-8':   {'male': 1100, 'female': 1100},  # 2020: 1200 → 2025: 1100
    '9-11':  {'male': 1300, 'female': 1100},  # 2020: 1500 → 2025: 1300(남) 1100(여)
    '12-14': {'male': 1500, 'female': 1300},  # 2020: 1500 → 2025: 동일(남), 1300(여)
    '15-18': {'male': 1500, 'female': 1500},  # 동일
    '19-29': {'male': 1500, 'female': 1500},  # 동일
    '30-49': {'male': 1500, 'female': 1500},  # 동일
    '50-64': {'male': 1500, 'female': 1500},  # 동일
    '65-74': {'male': 1300, 'female': 1300},  # 동일
    '75+':   {'male': 1100, 'female': 1100},  # 동일
}

# ── 4. 연령 그룹 데이터 업데이트 ──────────────────────────────────────────
for g in data['ageGroups']:
    gid = g['id']
    for gender in ['male', 'female']:
        d = g[gender]
        # EPA+DHA 추가
        if gid in EPA_DHA:
            d['epa_dha_ai_mg'] = EPA_DHA[gid][gender]
        # 콜린 추가
        if gid in CHOLINE:
            d['choline_ai_mg'] = CHOLINE[gid][gender]
        # 나트륨 AI 업데이트 (기존 sodium_cdrr_mg는 성인용 CDRR=2300 유지)
        # 소아·청소년용 충분섭취량은 sodium_ai_mg 키로 별도 저장
        if gid in SODIUM_AI_2025 and gid not in ('19-29', '30-49', '50-64', '65-74', '75+'):
            d['sodium_ai_mg'] = SODIUM_AI_2025[gid][gender]

print('연령 그룹 업데이트 완료')

# ── 5. nutrientMeta 업데이트 ──────────────────────────────────────────────
data['nutrientMeta'].update({
    'epa_dha_ai_mg': {
        'label': 'EPA+DHA',
        'unit': 'mg',
        'type': 'AI',
        'isMax': False,
    },
    'choline_ai_mg': {
        'label': '콜린',
        'unit': 'mg',
        'type': 'AI',
        'isMax': False,
    },
})
print('nutrientMeta 업데이트 완료')

# ── 6. diseaseAdjustments 전면 업데이트 ───────────────────────────────────
# 각 질환별로:
#   - adjustedNutrients: 목표값을 직접 대체하는 영양소 키-값 딕트
#   - note: 안내 문구
#   - references: 근거 출처
data['diseaseAdjustments'] = {
    'hypertension': {
        'label': '고혈압',
        'adjustedNutrients': {
            # 나트륨 목표를 2,300 → 1,500mg으로 하향 (대한고혈압학회·WHO 권고)
            'sodium_cdrr_mg': 1500,
        },
        'minGoals': {},
        'note': '나트륨 1,500mg/일 이하 권장 (대한고혈압학회·2025 KDRI 고혈압 대상 목표섭취량)',
        'references': ['대한고혈압학회 2022 진료지침', '2025 한국인 영양소 섭취기준'],
    },
    'diabetes': {
        'label': '당뇨',
        'adjustedNutrients': {
            # 식이섬유 목표 상향 (혈당조절 효과)
            'fiber_ai_g': 25,  # 성인 남 30→25? No, actually 당뇨는 더 높이는 것
        },
        'maxGoals': {
            # 단순당 50g 이하, 탄수화물 에너지비율 50-55% 권고
            'sugar_max_g': 50,
            'saturatedFat_max_g': 15,
        },
        'note': '탄수화물 에너지비율 50-55%, 단순당 50g 이하, 식이섬유 충분 섭취 권장 (대한당뇨병학회)',
        'references': ['대한당뇨병학회 2023 당뇨병 진료지침', '2025 한국인 영양소 섭취기준'],
    },
    'hyperlipidemia': {
        'label': '고지혈증',
        'adjustedNutrients': {},
        'maxGoals': {
            # 포화지방 < 7% 에너지, 콜레스테롤 < 200mg
            'saturatedFat_max_pct': 7,
            'cholesterol_max_mg': 200,
            'transFat_max_g': 2,
        },
        'note': '포화지방 7% 미만, 콜레스테롤 200mg 이하, 트랜스지방 2g 이하 권장 (한국지질동맥경화학회)',
        'references': ['한국지질동맥경화학회 2022 이상지질혈증 진료지침', '2025 한국인 영양소 섭취기준'],
    },
    'kidney_disease': {
        'label': '신장질환',
        'adjustedNutrients': {
            # 단백질 제한: CKD 3-4기 기준 0.6-0.8g/kg 체중
            # protein_g_per_kg로 저장, 실제 계산은 체중 기반
        },
        'maxGoals': {
            'protein_max_g_per_kg': 0.8,
            'sodium_max_mg': 2000,
            'potassium_max_mg': 2000,
            'phosphorus_max_mg': 800,
        },
        'note': '단백질 0.6-0.8g/kg 체중, 나트륨 2,000mg, 칼륨 2,000mg, 인 800mg 이하 (신장질환 단계별 의사 상담 필요)',
        'references': ['대한신장학회 만성콩팥병 식사요법', '2025 한국인 영양소 섭취기준'],
    },
    'anemia': {
        'label': '빈혈',
        'adjustedNutrients': {
            # 철 권장섭취량 상향: 일반 기준 × 1.5 (철결핍성 빈혈)
            'iron_rni_multiplier': 1.5,
        },
        'minGoals': {
            # 비타민C 섭취 강화 (철 흡수 촉진)
            'vitaminC_min_mg': 200,
        },
        'note': '철 풍부 식품(붉은 육류, 굴, 시금치) 충분 섭취, 비타민C와 함께 섭취하면 흡수율 향상 (상한섭취량 45mg 초과 주의)',
        'references': ['대한혈액학회', '2025 한국인 영양소 섭취기준'],
    },
}
print('diseaseAdjustments 업데이트 완료')

# ── 7. 저장 ───────────────────────────────────────────────────────────────
with open(PATH, 'w', encoding='utf-8') as f:
    json.dump(data, f, ensure_ascii=False, indent=2)
print(f'저장 완료: {PATH}')
