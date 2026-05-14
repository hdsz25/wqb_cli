#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: run.sh RUN_DIR [NODE_DIR]"
  exit 1
fi

RUN_DIR="$1"
SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
ROOT_DIR="$(realpath "$SCRIPT_DIR/../../..")"
PYTHON_EXE="$ROOT_DIR/.venv/bin/python"
NODE_TMP="/tmp/codex_node_dir_A.txt"

if [ -z "$2" ]; then
  "$PYTHON_EXE" "$ROOT_DIR/workflow/shared/resolve_node_dir.py" "$RUN_DIR" "A_login_shared_auth" create > "$NODE_TMP"
  NODE_DIR=$(cat "$NODE_TMP")
else
  NODE_DIR="$2"
fi

if [ "$NODE_DIR" == "STEP_LIMIT_EXCEEDED" ]; then
  exit 99
fi

mkdir -p "$NODE_DIR"

"$PYTHON_EXE" "$ROOT_DIR/wqb_core/user/post_authentication.py" > "$NODE_DIR/post_authentication.json"
if [ $? -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "$ROOT_DIR/wqb_core/user/get_authentication.py" > "$NODE_DIR/get_authentication.json"
if [ $? -ne 0 ]; then exit 1; fi

cat <<EOF > "$NODE_DIR/node_summary.md"
# Login and Shared Auth

## Commands
- "$PYTHON_EXE" "$ROOT_DIR/wqb_core/user/post_authentication.py"
- "$PYTHON_EXE" "$ROOT_DIR/wqb_core/user/get_authentication.py"

## Outputs
- post_authentication.json
- get_authentication.json
EOF

echo "Node completed: login_and_shared_auth"
echo "Output directory: $NODE_DIR"

if [ -f "$NODE_TMP" ]; then rm "$NODE_TMP"; fi
