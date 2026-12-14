#!/data/data/com.termux/files/usr/bin/bash
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
PROJECTS="${ROOT}/projects"

kill_vite() {
  local fe_dir="$1"
  pids=$(ps aux | grep -E "vite.*${fe_dir}" | grep -v grep | awk '{print $2}')
  if [[ -n "$pids" ]]; then
    echo "发现运行中的 vite 进程: $pids"
    for pid in $pids; do
      kill "$pid" 2>/dev/null
      sleep 0.2
      if ps -p "$pid" >/dev/null 2>&1; then
        echo "强制杀死 $pid"
        kill -9 "$pid" 2>/dev/null
      fi
    done
  fi
}

for dir in "${PROJECTS}"/*; do
  fe="${dir}/frontend"
  target="${fe}/node_modules/.vite"
  if [ -d "$target" ]; then
    echo "==== 处理 ${fe} ===="
    kill_vite "$fe"
    echo "清理：$target"
    rm -rf "$target"
  fi
done
echo "✅ 全部完成"