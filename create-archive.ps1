# Скрипт для создания архива для загрузки на сервер

Write-Host "`n📦 Создание архива для загрузки на сервер...`n" -ForegroundColor Cyan

# Список файлов для архива
$files = @(
    "practicum.html",
    "styles.css",
    "app.js",
    "loader.js",
    "sections",
    "*.webp",
    "*.png",
    "*.gif",
    "*.jpg"
)

# Создаем архив
$archiveName = "lego-wedo-practicum.zip"

if (Test-Path $archiveName) {
    Remove-Item $archiveName
}

# Используем Compress-Archive
$filesToCompress = @()
$filesToCompress += Get-Item "practicum.html", "styles.css", "app.js", "loader.js"
$filesToCompress += Get-ChildItem -Directory "sections"
$filesToCompress += Get-ChildItem -File *.webp, *.png, *.gif, *.jpg -ErrorAction SilentlyContinue

Compress-Archive -Path $filesToCompress -DestinationPath $archiveName -Force

$size = [math]::Round((Get-Item $archiveName).Length / 1MB, 2)

Write-Host "✅ Архив создан: $archiveName ($size MB)" -ForegroundColor Green
Write-Host "`nТеперь загрузите этот архив на любой хостинг:" -ForegroundColor Yellow
Write-Host "  • Netlify: https://app.netlify.com/drop" -ForegroundColor White
Write-Host "  • Vercel: https://vercel.com" -ForegroundColor White
Write-Host "  • Или ваш хостинг через FTP`n" -ForegroundColor White
