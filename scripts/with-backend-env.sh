#!/usr/bin/env bash
# Load Spaces keys from terraform.tfvars into AWS_* for the S3 backend, then exec.
# Usage (from a stack directory): ../../../scripts/with-backend-env.sh terraform apply
set -euo pipefail
tfvars="${TFVARS:-terraform.tfvars}"
if [[ ! -f "$tfvars" ]]; then
  echo "missing ${tfvars} (copy terraform.tfvars.example)" >&2
  exit 1
fi
eval "$(python3 - "$tfvars" <<'PY'
import re, shlex, sys
text = open(sys.argv[1], encoding="utf-8").read()

def grab(name: str) -> str:
    m = re.search(rf'^{name}\s*=\s*"([^"]*)"', text, re.M)
    return m.group(1) if m else ""

aid, secret = grab("spaces_access_id"), grab("spaces_secret_key")
if not aid or not secret or "placeholder" in aid:
    print('echo "set spaces_access_id and spaces_secret_key in terraform.tfvars" >&2; exit 1')
    raise SystemExit(0)
print(f"export AWS_ACCESS_KEY_ID={shlex.quote(aid)}")
print(f"export AWS_SECRET_ACCESS_KEY={shlex.quote(secret)}")
PY
)"
exec "$@"
