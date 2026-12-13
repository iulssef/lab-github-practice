$ErrorActionPreference = 'Stop'
$Root = Split-Path $PSScriptRoot -Parent
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch {}
# подхватываем программы, установленные после открытия окна
if ($env:OS -eq 'Windows_NT') {
    $env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User') + ';' + $env:Path
}
if ($Root -match '[^\x20-\x7E]') {
    Write-Host "ОШИБКА: в пути есть русские или особые буквы: $Root" -ForegroundColor Red
    Write-Host "Переместите папку Lab5 в C:\Lab5 и запустите снова."
    exit 1
}
function Step($text) { Write-Host "`n=== $text ===" -ForegroundColor Cyan }
function Check($what) { if ($LASTEXITCODE -ne 0) { throw "Не получилось: $what. Смотрите сообщения выше и раздел ПРОБЛЕМЫ в README.txt" } }
function Need($cmd) {
    if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) { throw "Не найдена программа '$cmd'. Запустите 0_INSTALL.cmd, затем перезагрузите компьютер." }
}
function Fail($e) { Write-Host "`nОШИБКА: $($e.Exception.Message)" -ForegroundColor Red; exit 1 }
