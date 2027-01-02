```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/core.yaml
sed -i 's|cost_center_unassigned|team: core|g' /opt/idp/finops/core.yaml
cat /opt/idp/finops/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/core.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
