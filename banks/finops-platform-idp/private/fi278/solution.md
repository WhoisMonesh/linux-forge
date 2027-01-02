```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/docs.yaml
sed -i 's|cost_center_unassigned|team: docs|g' /opt/idp/finops/docs.yaml
cat /opt/idp/finops/docs.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/docs.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
