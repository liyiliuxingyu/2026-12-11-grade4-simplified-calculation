#!/usr/bin/env bash
# 编译 题目版.pdf 和 答案版.pdf（各跑两遍 xelatex）
set -euo pipefail
cd "$(dirname "$0")"
for f in 题目版 答案版; do
  xelatex -interaction=nonstopmode -halt-on-error "$f.tex" >/dev/null
  xelatex -interaction=nonstopmode -halt-on-error "$f.tex" >/dev/null
  rm -f "$f.aux" "$f.log" "$f.out"
done
echo "编译完成：题目版.pdf、答案版.pdf"
