# Recipe Seed Scraper - Agent Memory

## Project Context
- App: ReFeco (Flutter, Feature-First, Freezed, Riverpod, Drift)
- Seed data location: `/c/Users/broke/projects/refeco/assets/data/`
  - `recipes.json` - recipe list
  - `ingredients.json` - ingredient list

## Data Format (recipes.json)
```json
{
  "id": "7071387",            // 만개의레시피 recipe ID (string, no prefix)
  "title": "레시피 이름",
  "category": "반찬",         // see category list below
  "servings": 5,              // int
  "cookingTime": "20분 이내", // normalized string
  "difficulty": "초급",       // 초급 | 중급 | 고급 | 아무나
  "tags": ["국", "소고기"],
  "ingredients": [{"name": "미역", "amount": "5인분"}],
  "steps": [{"order": 1, "description": "..."}],
  "sourceUrl": "https://www.10000recipe.com/recipe/7071387"
}
```

## Data Format (ingredients.json)
```json
{
  "id": "ing_001",             // sequential: ing_1, ing_2, ...ing_1536 as of 2026-03
  "name": "미역",
  "category": "해조류",
  "defaultUnit": "g",
  "alternativeUnits": ["줌","인분"],
  "storageType": "실온",       // 실온 | 냉장 | 냉동
  "shelfLifeDays": 365,
  "nutrition": { ... },        // all fields required, use 0 if unknown
  "gramsPerUnit": 10
}
```

## 10000recipe.com HTML Patterns (confirmed 2026-03)
- Title: second `<h3>` tag (plain, no class) - first h3 is IE browser warning
- Servings: `<span class="view2_summary_info1">N인분</span>`
- Cooking time: `<span class="view2_summary_info2">15분 이내</span>`
- Difficulty: `<span class="view2_summary_info3">초급</span>`
- Ingredient names: `<div class="ingre_list_name"><a>NAME</a></div>`
- Ingredient amounts: `<span class="ingre_list_ea">AMOUNT</span>` (NOT ingre_list_amount)
- Steps: `<div id="stepDivN" class="view_step_cont ..."><div id="stepdescrN" class="media-body">DESC</div>`
- Tags: `<ul class="view2_tag"><li>tag</li></ul>`

## Category Values Used
반찬, 볶음, 밥, 기타, 국/탕, 덮밥, 무침/나물, 면/만두, 구이, 밥/죽/떡,
파스타, 샐러드, 전/부침, 빵, 찜, 떡/과자, 양식, 볶음밥, 찌개, 조림,
김치/절임, 분식, 피자, 소스/양념, 음료, 간식

## Encoding Notes
- The site returns UTF-8 encoded HTML
- Windows terminal (CP949) will display garbled text - this is a display issue only
- Always use `encoding='utf-8'` when reading/writing JSON files
- Use `sys.stdout.buffer.write(text.encode('utf-8'))` to display Korean in Windows terminal
- Use `json.dumps(..., ensure_ascii=False)` to preserve Korean in JSON output

## As of 2026-03-10
- recipes.json: 351 entries (170 original + 181 new)
- ingredients.json: 596 entries (354 original + 242 new)
- Last ingredient ID number: 1536 (next new ingredient: ing_1537)
- Recipe IDs are string format of 만개의레시피 numeric IDs

## Scraping Approach
- Use urllib.request with User-Agent and Accept-Encoding: identity
- Polite delay: 0.7s between requests
- The site allows ~200 requests without rate limiting
- Recipe list pages: `https://www.10000recipe.com/recipe/list.html?order=reco&page=N`
  - Each page has ~40 recipe IDs
- Recipe URL pattern: `https://www.10000recipe.com/recipe/XXXXXXX`

See: `patterns.md` for detailed regex patterns
