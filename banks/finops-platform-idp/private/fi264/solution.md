```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/calc.yaml
sed -i 's|cost_center_unassigned|team: calc|g' /opt/idp/finops/calc.yaml
cat /opt/idp/finops/calc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/calc.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
