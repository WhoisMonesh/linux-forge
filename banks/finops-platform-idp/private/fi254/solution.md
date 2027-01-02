```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/arch.yaml
sed -i 's|cost_center_unassigned|team: arch|g' /opt/idp/finops/arch.yaml
cat /opt/idp/finops/arch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/arch.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
