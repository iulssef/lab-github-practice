. "$PSScriptRoot\common.ps1"
try {
    Need dotnet
    $proj = Join-Path $Root 'C_nuget\Logger\Logger.csproj'
    Write-Host "Придумайте уникальное окончание имени пакета (латиница и цифры), например IvanovaAnna2026"
    $suffix = Read-Host "Окончание"
    if ($suffix -notmatch '^[A-Za-z0-9]+$') { throw "Только латинские буквы и цифры, без пробелов." }
    $author = Read-Host "Ваше имя латиницей (Enter = $suffix)"
    if (-not $author) { $author = $suffix }
    $author = [Security.SecurityElement]::Escape($author)
    $text = Get-Content $proj -Raw -Encoding UTF8
    $text = $text -replace '<PackageId>.*?</PackageId>', "<PackageId>AppLogger.$suffix</PackageId>"
    $text = $text -replace '<Authors>.*?</Authors>', "<Authors>$author</Authors>"
    $text = $text -replace '<Company>.*?</Company>', "<Company>$author</Company>"
    Set-Content $proj $text -Encoding UTF8
    $out = Join-Path $Root 'C_nuget\packages'
    if (Test-Path $out) { Remove-Item $out -Recurse -Force }
    Step "dotnet pack"
    dotnet pack $proj -c Release -o $out; Check "dotnet pack"
    Set-Content (Join-Path $Root 'C_nuget\package-id.txt') "AppLogger.$suffix"
    Write-Host "`nПакет создан: C_nuget\packages\AppLogger.$suffix.1.0.0.nupkg" -ForegroundColor Green
} catch { Fail $_ }
