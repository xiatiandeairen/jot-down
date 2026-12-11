#!/bin/bash
# 把两个假知识库（通用库 notes、工作库 notes-local）变成 git 仓库，供写入和提交类场景使用。
set -e
for lib in notes notes-local; do
  cd "$(dirname "$0")/$lib"
  git init -q -b main
  git -c user.name=eval -c user.email=eval@example.invalid add -A
  git -c user.name=eval -c user.email=eval@example.invalid commit -q -m "docs: seed $lib"
  cd - >/dev/null
done
