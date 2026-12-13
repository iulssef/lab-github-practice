. "$PSScriptRoot\common.ps1"
try {
    Need cmake
    $ver = '4.14.0'
    $dir = Join-Path $Root 'B_faces\opencv'
    New-Item -ItemType Directory -Force $dir | Out-Null
    $zip = Join-Path $dir "opencv-$ver.zip"
    $src = Join-Path $dir "opencv-$ver"
    $build = Join-Path $dir 'build'
    $inst = (Join-Path $dir 'install') -replace '\\','/'
    if (-not (Test-Path (Join-Path $src 'CMakeLists.txt'))) {
        Step "Скачивание исходников OpenCV $ver (около 100 МБ)"
        $ProgressPreference = 'SilentlyContinue'
        Invoke-WebRequest "https://github.com/opencv/opencv/archive/refs/tags/$ver.zip" -OutFile $zip
        Step "Распаковка"
        Expand-Archive $zip -DestinationPath $dir -Force
    }
    Step "Генерация проекта CMake"
    cmake -S $src -B $build "-DCMAKE_INSTALL_PREFIX=$inst" "-DBUILD_LIST=core,imgproc,imgcodecs,highgui,objdetect" "-DBUILD_TESTS=OFF" "-DBUILD_PERF_TESTS=OFF" "-DBUILD_EXAMPLES=OFF" "-DBUILD_opencv_apps=OFF" "-DWITH_IPP=OFF" "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
    Check "cmake (генерация OpenCV)"
    Step "Сборка и INSTALL (10-60 минут, не закрывайте окно)"
    cmake --build $build --config Release --target INSTALL --parallel; Check "сборка OpenCV"
    Write-Host "`nOpenCV собран. Теперь запустите 3_RUN_B.cmd" -ForegroundColor Green
} catch { Fail $_ }
