# 10000recipe.com Scraping Patterns

## Confirmed Working Regex Patterns (2026-03)

### Title (second h3 tag, plain, no class)
```python
h3_matches = list(re.finditer(r'<h3[^>]*>(.*?)</h3>', html, re.DOTALL))
for m in h3_matches:
    text = re.sub(r'<[^>]+>', '', m.group(1)).strip()
    if text and len(text) > 2 and len(text) < 100 and 'Internet' not in text:
        title = text; break
```

### Servings, Time, Difficulty
```python
info1 = re.search(r'<span[^>]*class="view2_summary_info1"[^>]*>(.*?)</span>', html)
# "2인분" -> int(re.search(r'(\d+)', info1.group(1)).group(1))

info2 = re.search(r'<span[^>]*class="view2_summary_info2"[^>]*>(.*?)</span>', html)
# "15분 이내" -> normalize_time(info2.group(1))

info3 = re.search(r'<span[^>]*class="view2_summary_info3"[^>]*>(.*?)</span>', html)
# "초급" -> one of: 초급, 중급, 고급, 아무나
```

### Ingredients (IMPORTANT: class is ingre_list_ea, NOT ingre_list_amount)
```python
ing_blocks = re.findall(
    r'<li[^>]*>\s*<div[^>]*class="[^"]*ingre_list_name[^"]*"[^>]*>(.*?)</div>.*?<span[^>]*class="[^"]*ingre_list_ea[^"]*"[^>]*>(.*?)</span>',
    html, re.DOTALL
)
# Each tuple: (name_html, amount_html)
```

### Steps (stepDivN > stepdescrN.media-body)
```python
step_blocks = re.findall(
    r'<div[^>]*id="stepDiv(\d+)"[^>]*>.*?<div[^>]*id="stepdescr\d+"[^>]*class="media-body"[^>]*>(.*?)</div>',
    html, re.DOTALL
)
# Each tuple: (order_string, desc_html)
```

### Tags
```python
tag_section = re.search(r'<ul[^>]*class="[^"]*view2_tag[^"]*"[^>]*>(.*?)</ul>', html, re.DOTALL)
if tag_section:
    tag_items = re.findall(r'<li[^>]*>(.*?)</li>', tag_section.group(1), re.DOTALL)
    tags = [re.sub(r'<[^>]+>', '', item).strip() for item in tag_items if item.strip()]
```

## Normalize Time
```python
def normalize_time(raw):
    if '시간 이상' in raw: return "60분 이상"
    if '시간' in raw:
        m = re.search(r'(\d+)\s*시간', raw)
        mins = int(m.group(1)) * 60
        return "60분 이상" if mins > 60 else "60분 이내"
    if '분' in raw:
        m = re.search(r'(\d+)\s*분', raw)
        mins = int(m.group(1))
        if mins <= 10: return "10분 이내"
        elif mins <= 15: return "15분 이내"
        elif mins <= 20: return "20분 이내"
        elif mins <= 30: return "30분 이내"
        elif mins <= 60: return "60분 이내"
        else: return "60분 이상"
    return "30분 이내"
```

## HTTP Fetch
```python
import urllib.request
headers = {
    'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
    'Accept-Language': 'ko-KR,ko;q=0.9',
    'Accept-Encoding': 'identity',  # Important: no gzip
    'Accept': 'text/html,application/xhtml+xml',
}
req = urllib.request.Request(url, headers=headers)
with urllib.request.urlopen(req, timeout=20) as resp:
    html = resp.read().decode('utf-8')  # Site is UTF-8
```

## Recipe List Page
```python
# Get 40 recipe IDs per page
url = f"https://www.10000recipe.com/recipe/list.html?order=reco&page={page}"
ids = re.findall(r'/recipe/(\d{7})', html)  # 7-digit IDs
```
