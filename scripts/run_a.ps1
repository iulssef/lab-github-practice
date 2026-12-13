. "$PSScriptRoot\common.ps1"
try {
    Need cmake
    $src = Join-Path $Root 'A_complex'
    $build = Join-Path $src 'build'
    if (Test-Path $build) { Remove-Item $build -Recurse -Force }
    Step "Генерация проекта CMake"
    cmake -S $src -B $build "-DCMAKE_BUILD_TYPE=Release"; Check "cmake (генерация)"
    Step "Сборка"
    cmake --build $build --config Release; Check "сборка"
    Step "Запуск"
    $exe = Get-ChildItem $build -Recurse -File | Where-Object { $_.Name -in 'complex_app.exe','complex_app' } | Select-Object -First 1
    & $exe.FullName; Check "запуск"
} catch { Fail $_ }
