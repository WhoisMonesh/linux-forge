```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/ci.yaml
sed -i 's|cost_center_unassigned|team: ci|g' /opt/idp/finops/ci.yaml
cat /opt/idp/finops/ci.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/ci.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
