#!/bin/bash

__help() {
  cat <<EOS >&2
Usage: hurl OP [CURL_OPTS]
OP:
  s: http code only
  r: response headers
  v: verbose output
  j: as a json
  h: response headers as a json

Envs:
  DRY:
    dry run if set
EOS
}

main() {
  local op="$1"
  if [ -z "$1" ]; then
    __help
    return 1
  fi

  shift
  local -a cmd=(curl -s -o /dev/null)
  case "$op" in
  "s") cmd+=(-w '%{http_code}') ;;
  "r") cmd+=(-D -) ;;
  "v") cmd+=(-v) ;;
  "j") cmd+=(-w '%{json}') ;;
  "h") cmd+=(-w '%{header_json}') ;;
  *)
    __help
    return 1
    ;;
  esac
  cmd+=("$@")
  if [ -n "$DRY" ]; then
    printf '%q ' "${cmd[@]}"
    echo
  else
    "${cmd[@]}"
  fi
}

main "$@"
