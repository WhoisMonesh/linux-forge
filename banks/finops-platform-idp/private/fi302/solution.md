```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/inv.yaml
sed -i 's|cost_center_unassigned|team: inv|g' /opt/idp/finops/inv.yaml
cat /opt/idp/finops/inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/inv.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
