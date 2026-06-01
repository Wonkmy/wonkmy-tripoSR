#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

if [ ! -f ".venv/Scripts/python.exe" ]; then
  powershell.exe -ExecutionPolicy Bypass -File setup.ps1
fi

IMAGE_PATH="${1:-examples/chair.png}"
OUTPUT_DIR="${2:-output}"

# 不指定模型目录时，保持 TripoSR 默认行为：首次运行自动从 HuggingFace 下载模型。
./.venv/Scripts/python.exe run.py "$IMAGE_PATH" --output-dir "$OUTPUT_DIR"
