#!/bin/bash


if ""=="" (
  echo Usage: run.bat ^<RUN_DIR^> ^<REGION^> ^<DELAY^> ^<CATEGORY^> [NODE_DIR] [MODE]
  exit 1
)

RUN_DIR=""$1""
REGION=""$2""
DELAY=""
CATEGORY=""
SCRIPT_DIR="%~dp0"
PYTHON_EXE="$ROOT_DIR/.venv/bin/python"
for %%I in ("1..\..\..") do ROOT_DIR="%%~fI"
NODE_TMP="/tmp\codex_node_dir_M.txt"
MODE="review"

if not "%~6"=="" MODE="%~6"

if ""=="" (
  "$PYTHON_EXE" ""$ROOT_DIR/"workflow\shared\resolve_node_dir.py" "1" "M_submit_light_tower_pool_sa_osm" create > ""$NODE_TMP""
  set /p NODE_DIR=<""$NODE_TMP""
) else
  NODE_DIR=""
)
if ""$NODE_DIR""=="STEP_LIMIT_EXCEEDED" exit 99

mkdir -p ""

"$PYTHON_EXE" "1scripts\prepare_submission_actions.py" "1" ""$NODE_DIR"" "1" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "1scripts\execute_submission_actions.py" ""$NODE_DIR"" "1" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "1scripts\write_summary.py" ""$NODE_DIR"" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

echo Node completed: submit_light_tower_pool_sa_osm
echo Output directory: "$NODE_DIR"

if exist ""$NODE_TMP"" rm -f "$NODE_TMP"

