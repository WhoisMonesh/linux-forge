```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/flag.yaml
sed -i 's|cost_center_unassigned|team: flag|g' /opt/idp/finops/flag.yaml
cat /opt/idp/finops/flag.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/flag.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
