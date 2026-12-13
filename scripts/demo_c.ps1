param([string]$Mode)
. "$PSScriptRoot\common.ps1"
try {
    Need dotnet
    $idFile = Join-Path $Root 'C_nuget\package-id.txt'
    if (-not (Test-Path $idFile)) { throw "Сначала запустите 4_PACK_C.cmd" }
    $id = (Get-Content $idFile -Raw).Trim()
    if (-not $Mode) { $Mode = Read-Host "1 = скачать с nuget.org (для сдачи), 2 = проверить локально без публикации" }
    if ($Mode -eq '2') { $source = Join-Path $Root 'C_nuget\packages' } else { $source = 'https://api.nuget.org/v3/index.json' }
    $app = Join-Path $Root 'C_nuget\DemoApp'
    foreach ($d in 'bin','obj','cache') { $p = Join-Path $app $d; if (Test-Path $p) { Remove-Item $p -Recurse -Force } }
    # отдельный кэш: пакет действительно берётся из выбранного источника
    $env:NUGET_PACKAGES = Join-Path $app 'cache'
    $csproj = Join-Path $app 'DemoApp.csproj'
    Set-Content $csproj '<Project Sdk="Microsoft.NET.Sdk"><PropertyGroup><OutputType>Exe</OutputType><TargetFramework>net10.0</TargetFramework></PropertyGroup></Project>'
    Step "Установка пакета $id из $source"
    dotnet add $csproj package $id --version 1.0.0 --source $source; Check "установка пакета (если пакет только что опубликован, подождите)"
    Step "Запуск приложения"
    dotnet run --project $csproj; Check "запуск"
} catch { Fail $_ }
