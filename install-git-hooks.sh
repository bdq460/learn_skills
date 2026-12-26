#!/usr/bin/env bash
# install-hooks.sh —— clone 后跑一次：./install-hooks.sh
set -euo pipefail

# 1) 找到仓库根（在子目录里跑也行）
root="$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "❌ 不是 git 仓库"; exit 1; }
cd "$root"
[ -d .githooks ] || { echo "❌ 没有 .githooks 目录"; exit 1; }

# 2) 关键一步：开关写进 .git/config（这台机器只做这一次）
# .githooks目录成为git hooks存放目录, 原.git/hooks目录不再有效
git config core.hooksPath .githooks

# 3) 给文件加可执行位（Windows clone / 下载 zip 常丢）
find .githooks -type f \( -name '*.sh' -o ! -name '*.*' \) -exec chmod +x {} +

# 4) 修正 git 索引里的权限位（当初若以 644 提交过）
n=0
while read -r mode _ _ path; do
  [ "$mode" = "100755" ] && continue
  git update-index --chmod=+x -- "$path" && n=$((n+1))
done < <(git ls-files -s .githooks)
[ "$n" -gt 0 ] && echo "ℹ️  已把 $n 个钩子在索引中标记为可执行，请再 commit 一次"

echo "✅ core.hooksPath = $(git config --get core.hooksPath)"
echo "✅ 已安装钩子："
(cd .githooks && find . -maxdepth 2 -type f | sort | sed 's/^/   /')
