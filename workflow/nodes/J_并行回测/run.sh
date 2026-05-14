#!/bin/bash


if [ -z "$1" ]; then
  echo Usage: run.bat ^<RUN_DIR^> ^<REGION^> ^<DELAY^> ^<CATEGORY^> [NODE_DIR]
  exit 1
fi

RUN_DIR=""$1""
REGION=""$2""
DELAY=""
CATEGORY=""
SCRIPT_DIR="%~dp0"
PYTHON_EXE="$ROOT_DIR/.venv/bin/python"
for %%I in ("1..\..\.."fi do ROOT_DIR="%%~fI"
NODE_TMP="/tmp\codex_node_dir_J.txt"

if [ -z "$1" ]; then
  "$PYTHON_EXE" ""$ROOT_DIR/"workflow\shared\resolve_node_dir.py" "1" "J_parallel_simulation" create > ""$NODE_TMP""
  set /p NODE_DIR=<""$NODE_TMP""
fi else
  NODE_DIR=""
fi
if ""$NODE_DIR""=="STEP_LIMIT_EXCEEDED" exit 99

mkdir -p ""

"$PYTHON_EXE" "1scripts\select_primary_batch.py" "1" ""$NODE_DIR"" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "1scripts\run_concurrent_simulate.py" "1" ""$NODE_DIR"" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "1scripts\extract_alpha_candidates.py" ""$NODE_DIR"" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "1scripts\write_summary.py" ""$NODE_DIR"" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

echo Node completed: parallel_simulation
echo Output directory: "$NODE_DIR"

if exist ""$NODE_TMP"" rm -f "$NODE_TMP"

