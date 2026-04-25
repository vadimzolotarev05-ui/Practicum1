#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Скрипт для извлечения секций из practicum.html
Запуск: python extract-sections.py
"""

import re
import os

# Читаем practicum.html
with open('practicum.html', 'r', encoding='utf-8') as f:
    html_content = f.read()

# Создаем папку sections если её нет
if not os.path.exists('sections'):
    os.makedirs('sections')

# Регулярное выражение для поиска секций
section_pattern = r'<section id="([^"]+)"[^>]*>(.*?)</section>'
matches = re.findall(section_pattern, html_content, re.DOTALL)

print('🚀 Начинаем извлечение секций из practicum.html...\n')

count = 0
total_size = 0

for section_id, section_inner in matches:
    # Восстанавливаем полный тег section
    section_content = f'<section id="{section_id}" class="section">{section_inner}</section>'
    
    filename = f'sections/{section_id}.html'
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(section_content)
    
    size_kb = len(section_content.encode('utf-8')) / 1024
    total_size += size_kb
    print(f'✅ {filename:<25} — {size_kb:.1f} KB')
    count += 1

print(f'\n🎉 Извлечено секций: {count}')
print(f'📁 Все файлы сохранены в папку: sections/')
print(f'\n📊 Статистика:')

# Подсчитываем размеры
original_size = os.path.getsize('practicum.html') / 1024
print(f'   Оригинальный practicum.html: {original_size:.1f} KB')
print(f'   Все секции вместе: {total_size:.1f} KB')
print(f'   Средний размер секции: {total_size/count:.1f} KB')
print(f'\n💡 Теперь при открытии страницы загружается только нужная секция!')
print(f'   Экономия трафика: ~{(1 - (total_size/count)/original_size)*100:.0f}% на каждую загрузку')
