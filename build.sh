#!/usr/bin/env bash
# 本地构建脚本：hugo --minify + pagefind 索引（与 CI 流程一致）
# 用法: ./build.sh
set -euo pipefail
cd "$(dirname "$0")"

HUGO_FLAGS="${HUGO_FLAGS:---gc --minify}"

# pagefind 1.6.0: 输出目录默认是 <site>/pagefind，主题(LoveIt)期望 /_pagefind
PAGEFIND_SUBDIR=_pagefind

# 优先 npx（node 环境自带缓存），否则用 PATH 中的 pagefind 二进制
if command -v npx >/dev/null 2>&1; then
  PAGEFIND=(npx --yes pagefind@1.6.0)
elif command -v pagefind >/dev/null 2>&1; then
  PAGEFIND=(pagefind)
else
  echo "::error::找不到 pagefind（npx 或独立二进制），无法生成搜索索引" >&2
  exit 1
fi

hugo ${HUGO_FLAGS}

"${PAGEFIND[@]}" --site ./public --output-subdir "${PAGEFIND_SUBDIR}"

test -f "public/${PAGEFIND_SUBDIR}/pagefind.js"
du -sh "public/${PAGEFIND_SUBDIR}"
echo "构建完成: public/（搜索索引位于 public/${PAGEFIND_SUBDIR}/）"
