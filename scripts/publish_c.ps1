. "$PSScriptRoot\common.ps1"
try {
    Need dotnet
    $pkg = Get-ChildItem (Join-Path $Root 'C_nuget\packages') -Filter *.nupkg -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $pkg) { throw "Пакета нет. Сначала запустите 4_PACK_C.cmd" }
    Write-Host "Будет опубликован: $($pkg.Name)"
    Write-Host "Вставьте API-ключ с nuget.org (правая кнопка мыши) и нажмите Enter. Символы скрыты."
    $secure = Read-Host "API key" -AsSecureString
    $key = [Net.NetworkCredential]::new('', $secure).Password
    dotnet nuget push $pkg.FullName --api-key $key --source https://api.nuget.org/v3/index.json; Check "публикация"
    Write-Host "`nОтправлено. Подождите 5-30 минут (проверка nuget.org), затем 6_DEMO_C.cmd" -ForegroundColor Green
} catch { Fail $_ }
