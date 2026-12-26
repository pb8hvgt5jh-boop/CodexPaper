param([switch]$Test)

$ErrorActionPreference = 'Stop'
$framework = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319'
$compiler = Join-Path $framework 'csc.exe'
if (-not (Test-Path -LiteralPath $compiler)) { throw 'Requires .NET Framework 4.x (x64) with WPF.' }
$src = Join-Path $PSScriptRoot 'src'
$bin = Join-Path $PSScriptRoot 'bin'
[void][System.IO.Directory]::CreateDirectory($bin)
$files = @(Get-ChildItem -LiteralPath $src -Filter '*.cs' -File | Sort-Object Name | Select-Object -ExpandProperty FullName)
$flags = @('/nologo','/optimize+','/platform:x64','/codepage:65001',
    "/lib:$framework\WPF",
    '/reference:WindowsBase.dll,PresentationCore.dll,PresentationFramework.dll,System.Xaml.dll,System.Web.Extensions.dll',
    "/resource:$src\Main.xaml,Main.xaml",
    "/win32manifest:$src\Paper.manifest")
if ($Test) {
    $target = Join-Path $bin 'Regression.exe'
    $flags += @('/target:exe','/main:CodexPaper.Regression')
    $files += (Join-Path $PSScriptRoot 'tests\Regression.cs')
} else {
    $target = Join-Path $bin 'CodexPaper.exe'
    $flags += '/target:winexe'
}
& $compiler @flags "/out:$target" @files
if ($LASTEXITCODE -ne 0) { throw 'Build failed.' }
Write-Output "Built $target"
if ($Test) {
    & $target
    if ($LASTEXITCODE -ne 0) { throw 'Regression failed.' }
}
