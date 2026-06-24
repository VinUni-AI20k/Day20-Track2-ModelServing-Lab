#!/usr/bin/env bash
# Linux setup for Day 20 lab. Tested on Ubuntu 22.04 / 24.04 and Fedora 40.
# Installs Python deps + llama.cpp prebuilt binary path. Skips Docker — install it
# yourself via your distro's docs (rootless is fine).
set -euo pipefail

cd "$(dirname "$0")/.."
LAB_ROOT="$(pwd)"

echo "==> Day 20 lab setup (Linux)"
echo "    repo: $LAB_ROOT"

# 1. Python virtualenv
if [[ ! -d .venv ]]; then
  echo "==> Creating .venv"
  uv add venv
fi

echo "==> Installing Python deps from requirements.txt"
uv pip install -r requirements.txt

# 2. llama-cpp-python (CPU build by default; CUDA build via env override)
if [[ "${LLAMA_CUDA:-0}" == "1" ]]; then
  CMAKE_ARGS="-DGGML_CUDA=on" uv pip install --upgrade --force-reinstall --no-cache-dir "llama-cpp-python[server]"
elif [[ "${LLAMA_VULKAN:-0}" == "1" ]]; then
  echo "==> Building llama-cpp-python with Vulkan support"
  CMAKE_ARGS="-DGGML_VULKAN=on" uv pip install --upgrade --force-reinstall --no-cache-dir "llama-cpp-python[server]"
else
  echo "==> Installing prebuilt llama-cpp-python (CPU)"
  uv pip install --upgrade "llama-cpp-python[server]"
fi

# 3. Probe hardware (writes hardware.json)
echo "==> Probing hardware"
uv run 00-setup/detect-hardware.py

# 4. Pull the recommended GGUF model
uv run 00-setup/download-model.py

echo
echo "==> Setup complete. Activate with: source .venv/bin/activate"
echo "==> Then proceed to: 01-llama-cpp-quickstart/README.md"
