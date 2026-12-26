#!/bin/bash

d="$(
  cd "$(dirname "$0")" || exit 1
  pwd
)"
python3 "${d}/git-log-json.py" "$@"
