```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/ha.yaml
sed -i 's|cost_center_unassigned|team: ha|g' /opt/idp/finops/ha.yaml
cat /opt/idp/finops/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/ha.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
