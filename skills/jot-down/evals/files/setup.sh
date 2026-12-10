#!/bin/bash
# 把假知识库变成 git 仓库，供写入和提交类场景使用。
set -e
cd "$(dirname "$0")/notes"
git init -q -b main
git -c user.name=eval -c user.email=eval@example.invalid add -A
git -c user.name=eval -c user.email=eval@example.invalid commit -q -m "docs: seed notes"
