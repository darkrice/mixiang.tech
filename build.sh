#!/usr/bin/env bash
# 本地构建脚本：hugo --gc --minify（与 CI 流程一致）
# 用法: ./build.sh
set -euo pipefail
cd "$(dirname "$0")"

HUGO_FLAGS="${HUGO_FLAGS:---gc --minify}"

hugo ${HUGO_FLAGS}

test -f public/index.html
echo "构建完成: public/"
