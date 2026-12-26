#!/usr/bin/env bash
set -euo pipefail
root="$(git rev-parse --show-toplevel)" || { echo "不是git仓库"; exit 1; }; cd "$root"
[ -d .githooks ] || { echo "缺 .githooks/"; exit 1; }

# 1. 如果全局设过 core.hooksPath，提醒一下（本地设置会覆盖它）
g="$(git config --global --get core.hooksPath || true)"; [ -n "$g" ] && echo "⚠️ 全局 core.hooksPath=$g，本仓库将用 .githooks 覆盖"

# 2. 关键开关：只对本仓库生效，写进 .git/config（不会 push）
git config --local core.hooksPath .githooks

# 3. 磁盘加可执行位
chmod +x .githooks/pre-commit
find .githooks/pre-commit.d -name '*.sh' -exec chmod +x {} +

# 4. 修正 git 索引里的权限位（Mac/Linux 一般已带，Windows/下载zip常是644）
n=0; while read -r m _ _ p; do
  case "$p" in .githooks/pre-commit|.githooks/pre-commit.d/*.sh)
    [ "$m" = 100755 ] && continue; git update-index --chmod=+x -- "$p" && n=$((n+1));; esac
done < <(git ls-files -s .githooks)
[ $n -gt 0 ] && echo "⚠️ 改了 $n 个索引权限，请 git add .githooks && git commit -m 'fix perms'"

echo "✅ Git 现在读：$(git rev-parse --git-path hooks)  （= .githooks 就对了）"
echo "冒烟测试："; .githooks/pre-commit && echo "✅ 安装完成，以后 commit 自动跑；跳过用 git commit --no-verify"
