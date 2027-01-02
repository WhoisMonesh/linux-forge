```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/bus.yaml
sed -i 's|cost_center_unassigned|team: bus|g' /opt/idp/finops/bus.yaml
cat /opt/idp/finops/bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/bus.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
