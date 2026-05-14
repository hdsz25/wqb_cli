#!/bin/bash
if [ -z "$1" ]; then
  echo "Usage: run.sh RUN_DIR [NODE_DIR]"
  exit 1
fi
RUN_DIR="$1"
SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
ROOT_DIR="$(dirname "$(dirname "$(dirname "$SCRIPT_DIR")")")"
PYTHON_EXE="$ROOT_DIR/.venv/bin/python"
NODE_TMP="/tmp/codex_node_dir_C.txt"

if [ -z "$2" ]; then
  "$PYTHON_EXE" "$ROOT_DIR/workflow/shared/resolve_node_dir.py" "$RUN_DIR" "C_pyramid_status" create > "$NODE_TMP"
  NODE_DIR=$(cat "$NODE_TMP")
else
  NODE_DIR="$2"
fi

mkdir -p "$NODE_DIR"
"$PYTHON_EXE" "$ROOT_DIR/wqb_core/user/get_pyramid_multipliers.py" > "$NODE_DIR/pyramid_multipliers.json"
"$PYTHON_EXE" "$ROOT_DIR/wqb_core/user/get_pyramid_alphas.py" > "$NODE_DIR/pyramid_alphas.json"

cat <<EOF_SUMMARY > "$NODE_DIR/node_summary.md"
# Pyramid Status
- pyramid_multipliers.json
- pyramid_alphas.json
EOF_SUMMARY
echo "Node completed: C_pyramid_status"
rm -f "$NODE_TMP"
