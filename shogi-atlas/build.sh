#!/bin/bash
# 将棋Atlas に入れている WebAssembly 版を組み立てる。
# 前もって Emscripten 7.0.1（emsdk）を入れ、emsdk_env.sh を読み込んでおく。
# 使い方：shogi-atlas/build.sh  → source/yaneuraou.js と source/yaneuraou.wasm ができる
set -eu
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/source"
make -j4 normal COMPILER=em++ TARGET_CPU=WASM PYTHON=python3 \
  YANEURAOU_EDITION=YANEURAOU_ENGINE_SFNN_ka2_4096_8_64_progress8 \
  TARGET=yaneuraou.js EM_EXPORT_NAME=YaneuraOu \
  "EXTRA_LDFLAGS=-sINCOMING_MODULE_JS_API=[print,printErr,postRun,preRun,wasmBinary,locateFile,mainScriptUrlOrBlob,instantiateWasm,onAbort] -sDEFAULT_LIBRARY_FUNCS_TO_INCLUDE=@$ROOT/shogi-atlas/libfuncs.json"
