$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Root

if (-not (Test-Path ".venv\Scripts\python.exe")) {
    # 使用 system-site-packages 是为了复用本机已有的 PyTorch/CUDA，避免重复下载大体积依赖。
    if (Get-Command py -ErrorAction SilentlyContinue) {
        py -3.10 -m venv --system-site-packages .venv
    } else {
        python -m venv --system-site-packages .venv
    }
}

.\.venv\Scripts\python.exe -m pip install --upgrade setuptools wheel
.\.venv\Scripts\python.exe -m pip install -r requirements.txt

Write-Host "Setup finished. Run: .\run_triposr.ps1 examples\chair.png"
