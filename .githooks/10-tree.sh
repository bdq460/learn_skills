#!/usr/bin/env bash
root="$(git rev-parse --show-toplevel)"; cd "$root"
echo "  📂 项目目录结构："
( command -v tree >/dev/null && \
  tree -a -C -I '.git|node_modules|__pycache__|.venv|venv|dist|build' --dirsfirst -L 4 . \
  || find . -path ./.git -prune -o -path '*/node_modules' -prune -o -print | sort ) | sed 's/^/    /'
exit 0
