param(
    [string]$ImagePath = "examples\chair.png",
    [string]$OutputDir = "output",
    [string]$ModelPath = "",
    [switch]$BakeTexture,
    [int]$TextureResolution = 2048
)

$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Root

if (-not (Test-Path ".venv\Scripts\python.exe")) {
    .\setup.ps1
}

$argsList = @("run.py", $ImagePath, "--output-dir", $OutputDir)

# 如果传入本地模型目录，就走本地模型；否则使用 README 默认值，首次运行会触发 HuggingFace 下载。
if ($ModelPath -ne "") {
    $argsList += @("--pretrained-model-name-or-path", $ModelPath)
}

if ($BakeTexture) {
    $argsList += @("--bake-texture", "--texture-resolution", "$TextureResolution")
}

.\.venv\Scripts\python.exe @argsList
