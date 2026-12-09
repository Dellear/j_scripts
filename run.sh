#!/bin/bash
cd /root/check-jd-page || exit 1
mkdir -p logs || exit 1
LOG_FILE="logs/$(date '+%Y-%m-%d_%H-%M-%S').log"
# 统一 locale，避免加载 nvm 时 manpath 输出 locale 警告。
export LANG='C.UTF-8'
export LC_ALL='C.UTF-8'
# 日志同时输出到控制台和文件。
exec > >(tee -a "$LOG_FILE") 2>&1

export NVM_DIR="$HOME/.nvm"
. "$NVM_DIR/nvm.sh" || exit 1
nvm use --silent default || exit 1
MACHINE=${1:-'[op]'}
exec node check-jd-page.js "$MACHINE"