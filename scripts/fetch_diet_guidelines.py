"""
삼성서울병원 질환별 식이 가이드라인 수집 스크립트
"""
import subprocess, re, json, time, html as htmllib

BASE = "http://www.samsunghospital.com/dept/medical/dietarySub01.do"

DISEASES = [
    # 성인질환
    ("성인질환", "당뇨병",       623, "D0000815", "002049"),
    ("성인질환", "비만",         625, "D0001509", "002049"),
    ("성인질환", "심혈관질환",   630, "D0002717", "002049"),
    ("성인질환", "소화기질환",   627, "D0002376", "002049"),
    ("성인질환", "신장질환",     629, "D0004316", "002049"),
    ("성인질환", "신경계질환",   628, "D0004352", "002049"),
    ("성인질환", "골다공증",     610, "D0000275", "002049"),
    ("성인질환", "변비",         624, "D0001380", "002049"),
    ("성인질환", "빈혈",         626, "D0001534", "002049"),
    ("성인질환", "요로결석",     631, "D0001653", "002049"),
    ("성인질환", "통풍",         617, "D0003385", "002049"),
    ("성인질환", "영양불량",    1115, "D0004678", "002049"),
    # 암질환
    ("암질환",   "항암치료",     619, "D0004663", "002052"),
    ("암질환",   "방사선치료",   614, "D0003786", "002052"),
    ("암질환",   "위암",         622, "D0001709", "002052"),
    ("암질환",   "대장암",       612, "D0000874", "002052"),
    ("암질환",   "간암",         608, "D0000093", "002052"),
    ("암질환",   "유방암",       620, "D0001742", "002052"),
    ("암질환",   "폐암",         618, "D0003490", "002052"),
    ("암질환",   "식도암",       840, "D0002505", "002052"),
    ("암질환",   "췌장암",       621, "D0003195", "002052"),
    ("암질환",   "전립선암",     616, "D0002073", "002052"),
    ("암질환",   "갑상선암",     609, "D0000130", "002052"),
    ("암질환",   "혈액암",       632, "D0003789", "002052"),
    ("암질환",   "두경부암",     613, "D0000019", "002052"),
    ("암질환",   "암예방",       615, "D0004664", "002052"),
    # 소아질환
    ("소아질환", "소아당뇨",     604, "D0004668", "002053"),
    ("소아질환", "소아비만",     605, "D0004667", "002053"),
    ("소아질환", "소아심혈관",  1118, "D0002717", "002053"),
    ("소아질환", "소아신장질환",1117, "D0004316", "002053"),
    ("소아질환", "성장부전",     607, "D0004665", "002053"),
    ("소아질환", "알레르기",     602, "D0004669", "002053"),
    ("소아질환", "위식도역류",  1116, "D0001703", "002053"),
    ("소아질환", "대사이상",     606, "D0004666", "002053"),
    ("소아질환", "케톤식이",     600, "D0004671", "002053"),
    ("소아질환", "영유아영양",   601, "D0004670", "002053"),
]

def fetch_page(content_id, ds_code, menu_id):
    url = (f"{BASE}?ds_code={ds_code}&content_id={content_id}"
           f"&cPage=1&DP_CODE=DD2&MENU_ID={menu_id}")
    result = subprocess.run(
        ['curl', '-s', '-L', '--max-redirs', '5',
         '-H', 'User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
         url],
        capture_output=True, timeout=30
    )
    return result.stdout.decode('utf-8', errors='replace')

def clean_text(t):
    t = htmllib.unescape(t)
    t = re.sub(r'<[^>]+>', ' ', t)
    t = re.sub(r'\s+', ' ', t)
    return t.strip()

def extract_content(html):
    """에디터 본문 추출"""
    # editorContents 또는 content 영역
    for pattern in [
        r'class="editorContents"[^>]*>(.*?)</div>\s*</div>',
        r'id="content"[^>]*>(.*?)</div>\s*</div>',
        r'class="dept_cont_wrap"[^>]*>(.*?)</section>',
    ]:
        m = re.search(pattern, html, re.DOTALL)
        if m:
            raw = m.group(1)
            text = clean_text(raw)
            if len(text) > 100:
                return text

    # fallback: 본문 영역에서 긴 텍스트 블록 추출
    paragraphs = re.findall(r'<p[^>]*>(.*?)</p>', html, re.DOTALL)
    texts = [clean_text(p) for p in paragraphs if len(clean_text(p)) > 50]
    return '\n'.join(texts) if texts else ''

def extract_tables(html):
    """표 데이터 추출"""
    tables = []
    for table_html in re.findall(r'<table[^>]*>(.*?)</table>', html, re.DOTALL | re.IGNORECASE):
        rows = []
        for row_html in re.findall(r'<tr[^>]*>(.*?)</tr>', table_html, re.DOTALL | re.IGNORECASE):
            cells = re.findall(r'<t[hd][^>]*>(.*?)</t[hd]>', row_html, re.DOTALL | re.IGNORECASE)
            cells = [clean_text(c) for c in cells if clean_text(c)]
            if cells:
                rows.append(cells)
        if rows:
            tables.append(rows)
    return tables

results = []

for category, name, cid, ds_code, menu_id in DISEASES:
    print(f"  [{category}] {name} (content_id={cid}) 수집 중...")
    try:
        html = fetch_page(cid, ds_code, menu_id)
        content = extract_content(html)
        tables = extract_tables(html)
        results.append({
            "category": category,
            "disease": name,
            "content_id": cid,
            "content": content[:3000],  # 최대 3000자
            "tables": tables[:5],        # 최대 5개 표
        })
        print(f"    -> 본문 {len(content)}자, 표 {len(tables)}개")
    except Exception as e:
        print(f"    -> 오류: {e}")
        results.append({
            "category": category,
            "disease": name,
            "content_id": cid,
            "content": "",
            "tables": [],
            "error": str(e),
        })
    time.sleep(0.5)

# JSON으로 저장
out_path = "C:/Users/broke/projects/refeco/scripts/diet_guidelines_raw.json"
with open(out_path, 'w', encoding='utf-8') as f:
    json.dump(results, f, ensure_ascii=False, indent=2)

print(f"\n✅ 저장 완료: {out_path} ({len(results)}건)")
