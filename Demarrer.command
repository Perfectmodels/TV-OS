#!/bin/sh
set -eu
cd "$(dirname "$0")"
if [ ! -x .venv/bin/python ]; then python3 -m venv .venv; fi
if ! .venv/bin/python -c 'import llama_cpp' 2>/dev/null; then
 index=cpu
 if [ "$(uname -sm)" = 'Darwin arm64' ]; then index=metal; fi
 .venv/bin/python -m pip install --prefer-binary --extra-index-url "https://abetlen.github.io/llama-cpp-python/whl/$index" llama-cpp-python==0.3.38
fi
exec .venv/bin/python tvos.py
