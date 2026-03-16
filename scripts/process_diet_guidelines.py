"""
수집된 삼성서울병원 식이 가이드라인 JSON을 가공해서
질병별 권장 영양소 마크다운 및 JSON 파일로 생성
"""
import json, re, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')

with open('C:/Users/broke/projects/refeco/scripts/diet_guidelines_raw.json', encoding='utf-8') as f:
    raw = json.load(f)

def extract_nutrient_info(content, tables):
    """본문과 표에서 영양소 관련 정보를 추출"""
    info = {
        "recommended_foods": [],
        "restricted_foods": [],
        "key_nutrients": {},
        "guidelines": [],
    }

    text = content

    # 권장/제한 식품 패턴
    rec_patterns = [
        r'권장[^:：]*[：:]\s*([^\n。.]+)',
        r'먹어[야도][^:：\n]*[：:\s]?\s*([^\n。.]+)',
        r'좋은 식품[：:]\s*([^\n。.]+)',
        r'섭취를 권장[^\n]*[：:]\s*([^\n。.]+)',
    ]
    rest_patterns = [
        r'제한[^:：]*[：:]\s*([^\n。.]+)',
        r'피해[야도][^:：\n]*[：:\s]?\s*([^\n。.]+)',
        r'삼가[야도][^:：\n]*[：:\s]?\s*([^\n。.]+)',
        r'줄여[야도][^:：\n]*[：:\s]?\s*([^\n。.]+)',
    ]

    for pat in rec_patterns:
        for m in re.finditer(pat, text):
            item = m.group(1).strip()[:100]
            if item and item not in info["recommended_foods"]:
                info["recommended_foods"].append(item)

    for pat in rest_patterns:
        for m in re.finditer(pat, text):
            item = m.group(1).strip()[:100]
            if item and item not in info["restricted_foods"]:
                info["restricted_foods"].append(item)

    # 영양소 수치 패턴 (단백질, 나트륨, 칼로리 등)
    nutrient_patterns = {
        "calories": r'(\d+[\.,]?\d*)\s*(?:kcal|칼로리)',
        "protein": r'단백질[^\d]*(\d+[\.,]?\d*)\s*(?:g|그램)',
        "sodium": r'나트륨[^\d]*(\d+[\.,]?\d*)\s*(?:mg|밀리)',
        "potassium": r'칼륨[^\d]*(\d+[\.,]?\d*)\s*(?:mg|밀리)',
        "phosphorus": r'인[^\d]*(\d+[\.,]?\d*)\s*(?:mg|밀리)',
        "calcium": r'칼슘[^\d]*(\d+[\.,]?\d*)\s*(?:mg|밀리)',
        "fat": r'지방[^\d]*(\d+[\.,]?\d*)\s*(?:g|그램)',
        "carbohydrate": r'탄수화물[^\d]*(\d+[\.,]?\d*)\s*(?:g|그램)',
        "fiber": r'식이섬유[^\d]*(\d+[\.,]?\d*)\s*(?:g|그램)',
        "purine": r'퓨린[^\d]*(\d+[\.,]?\d*)\s*(?:mg|밀리)',
    }

    for key, pat in nutrient_patterns.items():
        m = re.search(pat, text)
        if m:
            info["key_nutrients"][key] = m.group(1)

    # 표에서 영양소 정보 추출
    for table in tables:
        if not table:
            continue
        for row in table:
            row_text = ' '.join(row)
            if any(kw in row_text for kw in ['g', 'mg', 'kcal', '단백질', '나트륨', '칼로리']):
                if len(row) >= 2:
                    key = row[0]
                    val = row[1] if len(row) > 1 else ''
                    if key and val:
                        info["key_nutrients"][key] = val

    # 핵심 가이드라인 문장 추출 (50자 이상 문장)
    sentences = re.split(r'[.。\n]', text)
    for s in sentences:
        s = s.strip()
        if 50 <= len(s) <= 200:
            if any(kw in s for kw in ['섭취', '제한', '권장', '필요', '중요', '조절', '주의', '감소', '증가']):
                if s not in info["guidelines"]:
                    info["guidelines"].append(s)
    info["guidelines"] = info["guidelines"][:10]

    return info


# 결과 구조 생성
output = []
for item in raw:
    info = extract_nutrient_info(item.get("content", ""), item.get("tables", []))
    output.append({
        "category": item["category"],
        "disease": item["disease"],
        "content_id": item["content_id"],
        "summary": item.get("content", "")[:500],
        "recommended_foods": info["recommended_foods"],
        "restricted_foods": info["restricted_foods"],
        "key_nutrients": info["key_nutrients"],
        "guidelines": info["guidelines"],
        "raw_tables": item.get("tables", [])[:3],
    })

# JSON 저장
json_path = 'C:/Users/broke/projects/refeco/assets/data/disease_diet_guidelines.json'
with open(json_path, 'w', encoding='utf-8') as f:
    json.dump(output, f, ensure_ascii=False, indent=2)

# 마크다운 생성
md_lines = [
    "# 삼성서울병원 질환별 식이 가이드라인",
    "",
    "> 출처: [삼성서울병원 영양팀](http://www.samsunghospital.com/dept/medical/dietarySub01.do)",
    "> 수집일: 2026-02-18",
    "",
    "---",
    "",
]

current_cat = None
for item in output:
    if item["category"] != current_cat:
        current_cat = item["category"]
        md_lines.append(f"## {current_cat}")
        md_lines.append("")

    md_lines.append(f"### {item['disease']}")
    md_lines.append("")

    if item["summary"]:
        md_lines.append("**개요**")
        md_lines.append("")
        md_lines.append(item["summary"][:300])
        md_lines.append("")

    if item["key_nutrients"]:
        md_lines.append("**주요 영양소 기준**")
        md_lines.append("")
        md_lines.append("| 영양소 | 기준값 |")
        md_lines.append("|--------|--------|")
        for k, v in item["key_nutrients"].items():
            md_lines.append(f"| {k} | {v} |")
        md_lines.append("")

    if item["guidelines"]:
        md_lines.append("**핵심 가이드라인**")
        md_lines.append("")
        for g in item["guidelines"]:
            md_lines.append(f"- {g}")
        md_lines.append("")

    if item["recommended_foods"]:
        md_lines.append("**권장 식품**")
        md_lines.append("")
        for f in item["recommended_foods"][:5]:
            md_lines.append(f"- {f}")
        md_lines.append("")

    if item["restricted_foods"]:
        md_lines.append("**제한 식품**")
        md_lines.append("")
        for f in item["restricted_foods"][:5]:
            md_lines.append(f"- {f}")
        md_lines.append("")

    if item["raw_tables"]:
        md_lines.append("**참고 표**")
        md_lines.append("")
        for table in item["raw_tables"][:2]:
            if len(table) >= 2:
                header = table[0]
                md_lines.append("| " + " | ".join(header) + " |")
                md_lines.append("|" + "---|" * len(header))
                for row in table[1:6]:
                    row_padded = row + [''] * (len(header) - len(row))
                    md_lines.append("| " + " | ".join(row_padded[:len(header)]) + " |")
                md_lines.append("")

    md_lines.append("---")
    md_lines.append("")

md_path = 'C:/Users/broke/projects/refeco/assets/data/disease_diet_guidelines.md'
with open(md_path, 'w', encoding='utf-8') as f:
    f.write('\n'.join(md_lines))

print(f"JSON 저장: {json_path}")
print(f"마크다운 저장: {md_path}")
print(f"총 {len(output)}개 질환 처리 완료")
for item in output:
    nutrients_count = len(item['key_nutrients'])
    guidelines_count = len(item['guidelines'])
    print(f"  [{item['category']}] {item['disease']}: 영양소={nutrients_count}개, 가이드라인={guidelines_count}개")
