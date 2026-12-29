```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/bill.yaml
sed -i 's|deprecated_policy_val|team: bill|g' /opt/idp/finops/bill.yaml
cat /opt/idp/finops/bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/bill.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
