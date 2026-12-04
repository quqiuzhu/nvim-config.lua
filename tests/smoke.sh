#!/usr/bin/env bash
# 启动冒烟测试：用真实配置 headless 启动一次 nvim，断言没有 Lua 报错 / 模块缺失。
# 依赖：本机已安装 nvim 且插件已就绪（可先执行 `make deps`）。
# 可通过环境变量 NVIM_SMOKE_WAIT_MS 调整等待时长（默认 8000ms）。
set -uo pipefail

wait_ms="${NVIM_SMOKE_WAIT_MS:-8000}"
log="$(mktemp -t nvim_smoke.XXXXXX)"
trap 'rm -f "$log"' EXIT

nvim --headless \
    -c "lua vim.defer_fn(function() print('SMOKE_OK') vim.cmd('qa!') end, ${wait_ms})" \
    >"$log" 2>&1
code=$?

if grep -qE 'E5[0-9]{2}:|Error detected|attempt to (index|call|concatenate)|module .+ not found' "$log"; then
    echo "== 冒烟测试失败：日志中出现错误 =="
    cat "$log"
    exit 1
fi

if [ "$code" -ne 0 ]; then
    echo "== 冒烟测试失败：nvim 退出码 $code =="
    cat "$log"
    exit 1
fi

if ! grep -q 'SMOKE_OK' "$log"; then
    echo "== 冒烟测试失败：未在超时内完成启动 =="
    cat "$log"
    exit 1
fi

echo "== 冒烟测试通过 =="
