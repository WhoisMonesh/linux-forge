```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/etl.yaml
sed -i 's|cost_center_unassigned|team: etl|g' /opt/idp/finops/etl.yaml
cat /opt/idp/finops/etl.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/etl.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
