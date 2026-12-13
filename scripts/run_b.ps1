param([string]$Image)
. "$PSScriptRoot\common.ps1"
try {
    Need cmake
    $b = Join-Path $Root 'B_faces'
    $inst = Join-Path $b 'opencv\install'
    if (-not (Test-Path $inst)) { throw "OpenCV ещё не собран. Сначала запустите 2_BUILD_OPENCV.cmd" }
    $cfg = Get-ChildItem $inst -Recurse -Filter OpenCVConfig.cmake | Sort-Object { $_.DirectoryName -notmatch 'lib$' } | Select-Object -First 1
    $xml = Get-ChildItem $inst -Recurse -Filter haarcascade_frontalface_alt2.xml | Select-Object -First 1
    if (-not $cfg -or -not $xml) { throw "Сборка OpenCV неполная. Запустите 2_BUILD_OPENCV.cmd ещё раз." }
    $build = Join-Path $b 'app\build'
    if (Test-Path $build) { Remove-Item $build -Recurse -Force }
    Step "Генерация и сборка программы"
    cmake -S (Join-Path $b 'app') -B $build "-DOpenCV_DIR=$($cfg.DirectoryName -replace '\\','/')"; Check "cmake"
    cmake --build $build --config Release; Check "сборка"
    $exe = Get-ChildItem $build -Recurse -Filter face_detect.exe | Select-Object -First 1
    if (-not $Image) { $Image = Join-Path $b 'lena.jpg' }
    if ($Image -match '[^\x20-\x7E]') { throw "В пути к картинке есть русские буквы. Переименуйте или переместите файл." }
    Step "Поиск лиц"
    & $exe.FullName $Image $xml.FullName (Join-Path $b 'result.jpg'); Check "поиск лиц"
    Write-Host "Результат сохранён: B_faces\result.jpg"
} catch { Fail $_ }
