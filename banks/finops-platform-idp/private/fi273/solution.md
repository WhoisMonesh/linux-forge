```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/crm.yaml
sed -i 's|cost_center_unassigned|team: crm|g' /opt/idp/finops/crm.yaml
cat /opt/idp/finops/crm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/crm.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
