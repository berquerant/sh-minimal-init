import sys
import subprocess
import json

DATETIME_FORMAT = '%Y-%m-%d %H:%M:%S'
FORMAT_MAP = {
    "hash": "%H",
    "tree": "%T",
    "parents": "%P",
    "author_name": "%an",
    "author_email": "%ae",
    "author_date": "%ad",
    "author_date_relative": "%ar",
    "committer_name": "%cn",
    "committer_email": "%ce",
    "committer_date": "%cd",
    "committer_date_relative": "%cr",
    "subject": "%s",
    "body": "%b",
}
FIELD_KEYS = sorted(FORMAT_MAP.keys())
FIELD_SEP = "\x00"
RECORD_SEP = "\x1e"
format_arg = "%x00".join(FORMAT_MAP[k] for k in FIELD_KEYS)
cmd = [
    "git",
    "log",
    f"--pretty=format:{format_arg}%x1e",
    f"--date=format:{DATETIME_FORMAT}",
    *sys.argv[1:],
]
try:
    p = subprocess.run(
        cmd,
        check=True,
        encoding="utf-8",
        errors="replace",
        stdout=subprocess.PIPE,
        stderr=None,
    )
except subprocess.CalledProcessError as e:
    sys.exit(e.returncode)
if not p.stdout:
    sys.exit(0)
for record in p.stdout.split(RECORD_SEP):
    record = record.lstrip("\r\n")
    if not record:
        continue
    values = record.split(FIELD_SEP)
    if len(values) != len(FIELD_KEYS):
        raise ValueError(
            f"Unexpected field count: expected {len(FIELD_KEYS)}, got {len(values)}"
        )
    d = dict(zip(FIELD_KEYS, values))
    d["parents"] = d["parents"].split()
    print(json.dumps(d, separators=(",", ":")))
