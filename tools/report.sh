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

SHA=$(curl -fsSL -H "Authorization: Bearer $TOKEN" \
      "https://api.github.com/repos/${REPO}/contents/${DEST}?ref=${BRANCH}" \
      2>/dev/null | python3 -c 'import sys,json;print(json.load(sys.stdin).get("sha",""))' 2>/dev/null || true)

# base64 передаём файлом, а не аргументом: у Linux лимит ~128 КБ на argv,
# и PNG в 200 КБ (b64 ~270 КБ) иначе молча не доедет (E2BIG).
BODY=$(python3 - "$FILE" "$SHA" "$BRANCH" "$DEST" <<'PY'
import base64, json, sys
path, sha, branch, dest = sys.argv[1:5]
b64 = base64.b64encode(open(path, "rb").read()).decode()
d = {"message": "CI report: " + dest, "content": b64, "branch": branch}
if sha:
    d["sha"] = sha
print(json.dumps(d))
PY
)
if printf '%s' "$BODY" | curl -fsSL -X PUT -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  --data-binary @- \
  "https://api.github.com/repos/${REPO}/contents/${DEST}" >/dev/null; then
  echo "report uploaded: ${DEST}"
else
  echo "report FAILED: ${DEST}"
  exit 1
fi
