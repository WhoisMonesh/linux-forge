```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/fin.yaml
sed -i 's|cost_center_unassigned|team: fin|g' /opt/idp/finops/fin.yaml
cat /opt/idp/finops/fin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/fin.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
