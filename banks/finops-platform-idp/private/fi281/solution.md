```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/evt.yaml
sed -i 's|cost_center_unassigned|team: evt|g' /opt/idp/finops/evt.yaml
cat /opt/idp/finops/evt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/evt.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
