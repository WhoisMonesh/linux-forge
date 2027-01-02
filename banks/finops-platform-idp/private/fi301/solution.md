```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/ing.yaml
sed -i 's|cost_center_unassigned|team: ing|g' /opt/idp/finops/ing.yaml
cat /opt/idp/finops/ing.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/ing.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
