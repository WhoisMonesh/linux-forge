```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/cdn.yaml
sed -i 's|cost_center_unassigned|team: cdn|g' /opt/idp/finops/cdn.yaml
cat /opt/idp/finops/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cdn.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
