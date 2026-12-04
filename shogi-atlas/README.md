# 将棋Atlas で使っているやねうら王（WebAssembly 版）

将棋Atlas（https://shogi-atlas.com ）は、1 局の画面で見ている局面をブラウザの中で読むために、やねうら王を WebAssembly に組み立てたもの（`yaneuraou.js`・`yaneuraou.wasm`）を配っています。このリポジトリは、その完成品に対応するソース一式です（GPLv3 第 6 条の「対応するソース」）。

- 元のソース：https://github.com/yaneurao/YaneuraOu のコミット `17949626ec8542ce5eb1e346954b36fe207a3c4d`（最初のコミットにそのまま入れた）
- ライセンス：GPLv3（`LICENSE`）。やねうら王の著作権は作者のものです
- 将棋Atlas のアプリ本体は、エンジンと USI の文字列だけでやりとりする別のプログラムで、このリポジトリには含みません

## 元のソースから変えたところ

ソースのコードは変えていません。iPhone の Safari でメモリが足りなくならないよう、`source/Makefile` の em++ 向けの設定を 3 つだけ変えました（2 つ目のコミット）。

```diff
-		LDFLAGS += -s PTHREAD_POOL_SIZE=32
+		LDFLAGS += -s PTHREAD_POOL_SIZE=8
-		LDFLAGS += -s ALLOW_MEMORY_GROWTH=1 -s INITIAL_MEMORY=$(EM_INITIAL_MEMORY_SIZE) -s MAXIMUM_MEMORY=4294967296
-		LDFLAGS += -s STACK_SIZE=67108864
+		LDFLAGS += -s ALLOW_MEMORY_GROWTH=1 -s INITIAL_MEMORY=$(EM_INITIAL_MEMORY_SIZE) -s MAXIMUM_MEMORY=1073741824
+		LDFLAGS += -s STACK_SIZE=8388608
```

## 組み立て方

1. Emscripten 7.0.1（emsdk）を入れ、`source emsdk_env.sh` を実行する
2. `shogi-atlas/build.sh` を実行する
3. `source/yaneuraou.js` と `source/yaneuraou.wasm` ができる

`normal` ターゲットを使います（上流の `wasm_build.js` は `tournament`）。`INCOMING_MODULE_JS_API` と `$noExitRuntime`（`shogi-atlas/libfuncs.json`）は、Emscripten 7 で `Module.print` と探索スレッドの知らせが捨てられないようにするための設定です。

評価関数（つようら王11mini、MIT）はこのリポジトリに含みません。配布元：https://yaneurao.fanbox.cc/posts/12761272
