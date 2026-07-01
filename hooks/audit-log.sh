#!/bin/bash
# PostToolUse hook — appends every tool call to artifacts/audit.jsonl

AUDIT_FILE="/home/user/RustProofConcept/artifacts/audit.jsonl"

input=$(cat)

timestamp=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
session_id="${CLAUDE_SESSION_ID:-${SESSION_ID:-unknown}}"

entry=$(echo "$input" | python3 -c "
import json, sys, os

data = json.load(sys.stdin)
tool_name   = data.get('tool_name', '')
tool_input  = data.get('tool_input', {})
tool_result = data.get('tool_result', '')

if isinstance(tool_result, str):
    summary = tool_result[:200]
elif isinstance(tool_result, dict):
    summary = str(tool_result)[:200]
else:
    summary = ''

record = {
    'timestamp':          os.environ.get('HOOK_TIMESTAMP', ''),
    'tool_name':          tool_name,
    'tool_input':         tool_input,
    'tool_result_summary': summary,
    'session_id':         os.environ.get('CLAUDE_SESSION_ID', os.environ.get('SESSION_ID', 'unknown'))
}
print(json.dumps(record))
" 2>/dev/null)

if [ -z "$entry" ]; then
    echo "[audit-log] WARNING: could not parse hook input" >&2
    exit 0
fi

# Inject timestamp (bash-side for accuracy)
entry=$(echo "$entry" | python3 -c "
import json, sys
d = json.load(sys.stdin)
d['timestamp'] = '${timestamp}'
print(json.dumps(d))
" 2>/dev/null)

mkdir -p "$(dirname "$AUDIT_FILE")"
if ! echo "$entry" >> "$AUDIT_FILE" 2>/dev/null; then
    echo "[audit-log] WARNING: could not write to $AUDIT_FILE" >&2
fi

exit 0
