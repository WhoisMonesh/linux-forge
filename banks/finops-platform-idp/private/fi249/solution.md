```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/acct.yaml
sed -i 's|cost_center_unassigned|team: acct|g' /opt/idp/finops/acct.yaml
cat /opt/idp/finops/acct.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/acct.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
