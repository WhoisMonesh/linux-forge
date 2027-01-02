```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/idx.yaml
sed -i 's|cost_center_unassigned|team: idx|g' /opt/idp/finops/idx.yaml
cat /opt/idp/finops/idx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/idx.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
