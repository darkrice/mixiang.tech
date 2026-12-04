#!/usr/bin/env bash
# 本地构建脚本：hugo --minify + pagefind 索引（与 CI 流程一致）
# 用法: ./build.sh                 # 默认 LoveIt
#       THEME=PaperMod ./build.sh  # PaperMod (叠加 hugo-papermod.toml)
set -euo pipefail
cd "$(dirname "$0")"

HUGO_FLAGS="${HUGO_FLAGS:---gc --minify}"
THEME="${THEME:-LoveIt}"
if [[ "$THEME" == "PaperMod" ]]; then
  HUGO_CONFIG_FLAGS="--config hugo.toml,hugo-papermod.toml"
else
  HUGO_CONFIG_FLAGS=""
fi

# pagefind 1.6.0: 输出目录默认是 <site>/pagefind，主题(LoveIt)期望 /_pagefind
PAGEFIND_SUBDIR=_pagefind

# 优先 npx（node 环境自带缓存），否则用 PATH 中的 pagefind 二进制
if command -v npx >/dev/null 2>&1; then
  PAGEFIND=(npx --yes pagefind@1.6.0)
elif command -v pagefind >/dev/null 2>&1; then
  PAGEFIND=(pagefind)
else
  # LoveIt 的 pagefind 搜索强依赖索引产物, 缺二进制直接失败;
  # PaperMod 用自带 Fuse 客户端搜索 (index.json), 不需要 pagefind。
  if [[ "$THEME" != "PaperMod" ]]; then
    echo "::error::找不到 pagefind（npx 或独立二进制），无法生成搜索索引" >&2
    exit 1
  fi
  PAGEFIND=()
fi

hugo ${HUGO_FLAGS} ${HUGO_CONFIG_FLAGS}

if [[ "$THEME" == "PaperMod" ]]; then
  echo "构建完成: public/（PaperMod, Fuse 搜索）"
  exit 0
fi

"${PAGEFIND[@]}" --site ./public --output-subdir "${PAGEFIND_SUBDIR}"

test -f "public/${PAGEFIND_SUBDIR}/pagefind.js"
du -sh "public/${PAGEFIND_SUBDIR}"
echo "构建完成: public/（搜索索引位于 public/${PAGEFIND_SUBDIR}/）"
