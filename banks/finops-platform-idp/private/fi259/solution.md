```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/bill.yaml
sed -i 's|cost_center_unassigned|team: bill|g' /opt/idp/finops/bill.yaml
cat /opt/idp/finops/bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/bill.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
