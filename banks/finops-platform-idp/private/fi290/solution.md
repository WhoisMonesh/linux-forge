```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/geo.yaml
sed -i 's|cost_center_unassigned|team: geo|g' /opt/idp/finops/geo.yaml
cat /opt/idp/finops/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/geo.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
