```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/batch.yaml
sed -i 's|cost_center_unassigned|team: batch|g' /opt/idp/finops/batch.yaml
cat /opt/idp/finops/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/batch.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
