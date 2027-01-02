```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/chat.yaml
sed -i 's|cost_center_unassigned|team: chat|g' /opt/idp/finops/chat.yaml
cat /opt/idp/finops/chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/chat.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
