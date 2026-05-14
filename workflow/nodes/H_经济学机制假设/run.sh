#!/bin/bash


if [ -z "" ]; then
  echo Usage: run.bat RUN_DIR REGION DELAY CATEGORY [NODE_DIR]
  exit 1
fi

if ""$2""=="" (
  echo Missing REGION
  exit 1
fi

if [ -z "$1" ]; then
  echo Missing DELAY
  exit 1
fi

if [ -z "$1" ]; then
  echo Missing CATEGORY
  exit 1
fi

RUN_DIR=""$1""
REGION=""$2""
DELAY=""
CATEGORY=""

SCRIPT_DIR="%~dp0"
PYTHON_EXE="$ROOT_DIR/.venv/bin/python"
for %%I in ("1..\..\.."fi do ROOT_DIR="%%~fI"
NODE_TMP="/tmp\codex_node_dir_H.txt"

if [ -z "$1" ]; then
  "$PYTHON_EXE" ""$ROOT_DIR/"workflow\shared\resolve_node_dir.py" "1" "H_mechanism_hypotheses" create > ""$NODE_TMP""
  set /p NODE_DIR=<""$NODE_TMP""
fi else
  NODE_DIR=""
fi
if ""$NODE_DIR""=="STEP_LIMIT_EXCEEDED" exit 99

mkdir -p ""

"$PYTHON_EXE" "1scripts\fetch_field_metadata.py" "1" ""$NODE_DIR"" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "1scripts\build_hypotheses.py" "1" ""$NODE_DIR"" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

"$PYTHON_EXE" "1scripts\write_summary.py" ""$NODE_DIR"" "1" "1" "1"
if [ 0 -ne 0 ]; then exit 1; fi

echo Node completed: mechanism_hypotheses
echo Output directory: "$NODE_DIR"

if exist ""$NODE_TMP"" rm -f "$NODE_TMP"

