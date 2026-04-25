# ═══════════════════════════════════════════════════════
# СКРИПТ ДЛЯ ИЗВЛЕЧЕНИЯ СЕКЦИЙ ИЗ practicum.html
# ═══════════════════════════════════════════════════════
# Запуск: .\extract-sections.ps1

Write-Host "`n🚀 Начинаем извлечение секций из practicum.html...`n" -ForegroundColor Cyan

# Читаем practicum.html
$htmlContent = Get-Content -Path "practicum.html" -Raw -Encoding UTF8

# Создаем папку sections если её нет
if (!(Test-Path "sections")) {
    New-Item -ItemType Directory -Path "sections" | Out-Null
}

# Регулярное выражение для поиска секций
$pattern = '<section id="([^"]+)"[^>]*>([\s\S]*?)</section>'
$matches = [regex]::Matches($htmlContent, $pattern)

$count = 0
$totalSize = 0

foreach ($match in $matches) {
    $sectionId = $match.Groups[1].Value
    $sectionContent = $match.Groups[0].Value
    
    $filename = "sections\$sectionId.html"
    $sectionContent | Out-File -FilePath $filename -Encoding UTF8 -NoNewline
    
    $sizeKB = [math]::Round((Get-Item $filename).Length / 1KB, 1)
    $totalSize += $sizeKB
    
    Write-Host "✅ $($filename.PadRight(25)) — $sizeKB KB" -ForegroundColor Green
    $count++
}

Write-Host "`n🎉 Извлечено секций: $count" -ForegroundColor Yellow
Write-Host "📁 Все файлы сохранены в папку: sections/`n" -ForegroundColor Yellow

# Статистика
$originalSize = [math]::Round((Get-Item "practicum.html").Length / 1KB, 1)
$avgSize = [math]::Round($totalSize / $count, 1)
$savings = [math]::Round((1 - $avgSize / $originalSize) * 100, 0)

Write-Host "📊 Статистика:" -ForegroundColor Cyan
Write-Host "   Оригинальный practicum.html: $originalSize KB"
Write-Host "   Все секции вместе: $totalSize KB"
Write-Host "   Средний размер секции: $avgSize KB"
Write-Host "`n💡 Теперь при открытии страницы загружается только нужная секция!" -ForegroundColor Magenta
Write-Host "   Экономия трафика: ~$savings% на каждую загрузку`n" -ForegroundColor Green
