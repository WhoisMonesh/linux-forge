```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/data.yaml
sed -i 's|cost_center_unassigned|team: data|g' /opt/idp/finops/data.yaml
cat /opt/idp/finops/data.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/data.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
