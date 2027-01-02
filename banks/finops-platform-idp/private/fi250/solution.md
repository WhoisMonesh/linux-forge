```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/adm.yaml
sed -i 's|cost_center_unassigned|team: adm|g' /opt/idp/finops/adm.yaml
cat /opt/idp/finops/adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/adm.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
