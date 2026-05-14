#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: run.sh RUN_DIR [MESSAGES_SUMMARY_LIMIT] [MESSAGES_FULL_LIMIT] [MESSAGES_OFFSET] [NODE_DIR]"
  exit 1
fi

RUN_DIR="$1"
MESSAGES_SUMMARY_LIMIT="${2:-20}"
MESSAGES_FULL_LIMIT="${3:-50}"
MESSAGES_OFFSET="${4:-0}"

SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
ROOT_DIR="$(dirname "$(dirname "$(dirname "$SCRIPT_DIR")")")"
PYTHON_EXE="$ROOT_DIR/.venv/bin/python"
NODE_TMP="/tmp/codex_node_dir_B.txt"

if [ -z "$5" ]; then
  "$PYTHON_EXE" "$ROOT_DIR/workflow/shared/resolve_node_dir.py" "$RUN_DIR" "B_theme_platform_opportunities" create > "$NODE_TMP"
  NODE_DIR=$(cat "$NODE_TMP")
else
  NODE_DIR="$5"
fi

if [ "$NODE_DIR" == "STEP_LIMIT_EXCEEDED" ]; then
  exit 99
fi

mkdir -p "$NODE_DIR"

"$PYTHON_EXE" "$ROOT_DIR/wqb_core/user/get_messages_summary.py" --limit "$MESSAGES_SUMMARY_LIMIT" > "$NODE_DIR/messages_summary.json"
if [ $? -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "$ROOT_DIR/wqb_core/user/get_messages.py" --limit "$MESSAGES_FULL_LIMIT" --offset "$MESSAGES_OFFSET" > "$NODE_DIR/messages_full.json"
if [ $? -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "$ROOT_DIR/wqb_core/community/get_events.py" > "$NODE_DIR/events.json"
if [ $? -ne 0 ]; then exit 1; fi

cat <<EOF > "$NODE_DIR/node_summary.md"
# Theme and Platform Opportunities

## Outputs
- messages_summary.json
- messages_full.json
- events.json
EOF

echo "Node completed: theme_and_platform_opportunities"
echo "Output directory: $NODE_DIR"

rm -f "$NODE_TMP"
