. "$PSScriptRoot\common.ps1"
try {
    Need winget
    Step "CMake"
    if (Get-Command cmake -ErrorAction SilentlyContinue) { winget upgrade -e --id Kitware.CMake }
    else { winget install -e --id Kitware.CMake; Check "установка CMake" }

    Step ".NET 10 SDK"
    winget install -e --id Microsoft.DotNet.SDK.10

    Step "Компилятор C++"
    $vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
    $vc = $null
    if (Test-Path $vswhere) { $vc = & $vswhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath }
    if ($vc) { Write-Host "Уже установлен: $vc" }
    else {
        Write-Host "Ставлю Visual Studio Build Tools с C++ (несколько ГБ, подождите)..."
        winget install -e --id Microsoft.VisualStudio.BuildTools --override "--wait --passive --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
        Write-Host "Если окно установки не появилось, смотрите README.txt, проблема 4."
    }
    Write-Host "`nГотово. ПЕРЕЗАГРУЗИТЕ компьютер." -ForegroundColor Green
} catch { Fail $_ }
