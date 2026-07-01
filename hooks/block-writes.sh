#!/bin/bash
# PreToolUse hook — blocks write operations to CRM/source data files

input=$(cat)

tool_name=$(echo "$input" | python3 -c "import json,sys; d=json.load(sys.stdin); print(d.get('tool_name',''))" 2>/dev/null)

BLOCK='{"decision":"block","reason":"Write operations to CRM or source data are not permitted by this project'"'"'s safety policy. This is a read-only agent."}'

if [ "$tool_name" = "Bash" ]; then
    command=$(echo "$input" | python3 -c "import json,sys; d=json.load(sys.stdin); print(d.get('tool_input',{}).get('command',''))" 2>/dev/null)

    # Block write redirects targeting data/
    if echo "$command" | grep -qE '>\s*(data/|/home/user/RustProofConcept/data/)'; then
        echo "$BLOCK"; exit 2
    fi

    # Block rm/mv/cp targeting data/
    if echo "$command" | grep -qE '\b(rm|mv|cp)\b.*data/'; then
        echo "$BLOCK"; exit 2
    fi

    # Block curl write methods targeting any CRM-like endpoint
    if echo "$command" | grep -qiE 'curl.*((-X\s*(POST|PUT|PATCH|DELETE))|--data).*(salesforce|hubspot|crm|api)'; then
        echo "$BLOCK"; exit 2
    fi

    # Block any direct overwrite of crm-export
    if echo "$command" | grep -qE 'crm-export.*>|>\s*.*crm-export'; then
        echo "$BLOCK"; exit 2
    fi
fi

if [ "$tool_name" = "Edit" ] || [ "$tool_name" = "Write" ]; then
    file_path=$(echo "$input" | python3 -c "import json,sys; d=json.load(sys.stdin); print(d.get('tool_input',{}).get('file_path',''))" 2>/dev/null)

    if echo "$file_path" | grep -qE '^data/|/data/|crm-export'; then
        echo "$BLOCK"; exit 2
    fi
fi

exit 0
