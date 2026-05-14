#!/bin/bash


if [ -z "$1" ]; then
  echo Usage: run.bat RUN_ROOT REGION DELAY CATEGORY [NODE_DIR]
  exit 1
fi

RUN_ROOT=""$1""
REGION=""$2""
DELAY=""
CATEGORY=""
SCRIPT_DIR="%~dp0"
for %%I in ("1..\..\.."fi do ROOT_DIR="%%~fI"
PYTHON_EXE="$ROOT_DIR/.venv/bin/python"
NODE_TMP="/tmp\codex_node_dir_K.txt"

if [ -z "$1" ]; then
  "$PYTHON_EXE" ""$ROOT_DIR/"workflow\shared\resolve_node_dir.py" "1" "K_diagnosis" create > ""$NODE_TMP""
  set /p NODE_DIR=<""$NODE_TMP""
fi else
  NODE_DIR=""
fi
if ""$NODE_DIR""=="STEP_LIMIT_EXCEEDED" exit 99

mkdir -p ""

"$PYTHON_EXE" "1scripts\fetch_alpha_details.py" "1" ""$NODE_DIR"" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "1scripts\build_diagnosis.py" ""$NODE_DIR"" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "1scripts\write_summary.py" ""$NODE_DIR"" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

NEXT_NODE_TMP="/tmp\codex_next_node_K.txt"
"$PYTHON_EXE" ""$ROOT_DIR/"workflow\shared\read_diagnosis_next_node.py" ""$NODE_DIR"\diagnosis__1_D1_1.json" > "1"
set /p NEXT_NODE=<"1"

if /I "1"=="BEST_K_BRANCH" (
  "$PYTHON_EXE" ""$ROOT_DIR/"workflow\shared\archive_to_best_k_error_branch.py" "1" ""$NODE_DIR""
  if [ 0 -ne 0 ]; then exit 1; fi
  echo Node completed: diagnosis
  echo Decision: BEST_K_BRANCH
  if exist "1" del "1"
  if exist ""$NODE_TMP"" rm -f "$NODE_TMP"
  
  exit /b 0
fi

echo Node completed: diagnosis
echo Output directory: "$NODE_DIR"

if exist "1" del "1"
if exist ""$NODE_TMP"" rm -f "$NODE_TMP"

