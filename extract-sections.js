// ═══════════════════════════════════════════════════════
// СКРИПТ ДЛЯ ИЗВЛЕЧЕНИЯ СЕКЦИЙ ИЗ practicum.html
// ═══════════════════════════════════════════════════════
// Запуск: node extract-sections.js

const fs = require('fs');
const path = require('path');

// Читаем practicum.html
const htmlContent = fs.readFileSync('practicum.html', 'utf8');

// Регулярное выражение для поиска секций
const sectionRegex = /<section id="([^"]+)"[^>]*>([\s\S]*?)<\/section>/g;

// Создаем папку sections если её нет
if (!fs.existsSync('sections')) {
  fs.mkdirSync('sections');
}

let match;
let count = 0;

console.log('🚀 Начинаем извлечение секций из practicum.html...\n');

while ((match = sectionRegex.exec(htmlContent)) !== null) {
  const sectionId = match[1];
  const sectionContent = match[0]; // Полный контент включая теги <section>
  
  const filename = `sections/${sectionId}.html`;
  fs.writeFileSync(filename, sectionContent, 'utf8');
  
  const size = (Buffer.byteLength(sectionContent, 'utf8') / 1024).toFixed(1);
  console.log(`✅ ${filename.padEnd(25)} — ${size} KB`);
  count++;
}

console.log(`\n🎉 Извлечено секций: ${count}`);
console.log(`📁 Все файлы сохранены в папку: sections/`);
console.log(`\n📊 Статистика:`);

// Подсчитываем размеры
const originalSize = (fs.statSync('practicum.html').size / 1024).toFixed(1);
let totalSectionsSize = 0;

fs.readdirSync('sections').forEach(file => {
  if (file.endsWith('.html')) {
    totalSectionsSize += fs.statSync(path.join('sections', file)).size;
  }
});

totalSectionsSize = (totalSectionsSize / 1024).toFixed(1);

console.log(`   Оригинальный practicum.html: ${originalSize} KB`);
console.log(`   Все секции вместе: ${totalSectionsSize} KB`);
console.log(`   Экономия при загрузке: ~${((originalSize - totalSectionsSize / count) / originalSize * 100).toFixed(0)}% (загружается только нужная секция)`);
