```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/hr.yaml
sed -i 's|cost_center_unassigned|team: hr|g' /opt/idp/finops/hr.yaml
cat /opt/idp/finops/hr.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/hr.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
