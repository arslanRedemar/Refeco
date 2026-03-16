#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import json
import sys

sys.stdout.reconfigure(encoding='utf-8')

with open('C:/Users/broke/projects/refeco/assets/data/ingredients.json', encoding='utf-8') as f:
    ingredients = json.load(f)
with open('C:/Users/broke/projects/refeco/assets/data/ingredient_prices.json', encoding='utf-8') as f:
    prices = json.load(f)

ing_names = set(i['name'] for i in ingredients)
price_names = set(p['name'] for p in prices)

only_in_ing = sorted(ing_names - price_names)
only_in_price = sorted(price_names - ing_names)

print(f'ingredients: {len(ing_names)}, prices: {len(price_names)}, 공통: {len(ing_names & price_names)}')
print(f'ingredients에만: {len(only_in_ing)}, prices에만: {len(only_in_price)}')
print()
print('=== ingredients에만 있는 항목 (가격 추가 필요) ===')
for n in only_in_ing:
    print(n)
print()
print('=== prices에만 있는 항목 (브랜드명) ===')
for n in only_in_price:
    print(n)
