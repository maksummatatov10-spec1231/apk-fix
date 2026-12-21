#!/bin/bash
# Upload a file into the repository so the agent can read CI output.
#   report.sh LOCAL_FILE PATH/IN/REPO
# Requires GITHUB_TOKEN, GITHUB_REPOSITORY, GITHUB_REF_NAME in the environment.
set -uo pipefail
FILE="$1"
DEST="$2"
REPO="${GITHUB_REPOSITORY:?GITHUB_REPOSITORY missing}"
TOKEN="${GITHUB_TOKEN:?GITHUB_TOKEN missing}"
BRANCH="${GITHUB_REF_NAME:?GITHUB_REF_NAME missing}"

B64=$(base64 -w0 "$FILE")
SHA=$(curl -fsSL -H "Authorization: Bearer $TOKEN" \
      "https://api.github.com/repos/${REPO}/contents/${DEST}?ref=${BRANCH}" \
      2>/dev/null | python3 -c 'import sys,json;print(json.load(sys.stdin).get("sha",""))' 2>/dev/null || true)

BODY=$(python3 - "$B64" "$SHA" "$BRANCH" "$DEST" <<'PY'
import json, sys
b64, sha, branch, dest = sys.argv[1:5]
d = {"message": "CI report: " + dest, "content": b64, "branch": branch}
if sha:
    d["sha"] = sha
print(json.dumps(d))
PY
)
curl -fsSL -X PUT -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d "$BODY" \
  "https://api.github.com/repos/${REPO}/contents/${DEST}" >/dev/null
echo "report uploaded: ${DEST}"
