```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/fed.yaml
sed -i 's|cost_center_unassigned|team: fed|g' /opt/idp/finops/fed.yaml
cat /opt/idp/finops/fed.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/fed.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
