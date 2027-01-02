```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/fw.yaml
sed -i 's|cost_center_unassigned|team: fw|g' /opt/idp/finops/fw.yaml
cat /opt/idp/finops/fw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/fw.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
