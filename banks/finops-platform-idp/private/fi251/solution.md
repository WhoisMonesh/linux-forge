```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/alert.yaml
sed -i 's|cost_center_unassigned|team: alert|g' /opt/idp/finops/alert.yaml
cat /opt/idp/finops/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/alert.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
