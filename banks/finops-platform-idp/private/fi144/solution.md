```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/chat.yaml
sed -i 's|cost_center_unassigned|name: chat-scale|g' /opt/idp/keda/chat.yaml
cat /opt/idp/keda/chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/chat.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
