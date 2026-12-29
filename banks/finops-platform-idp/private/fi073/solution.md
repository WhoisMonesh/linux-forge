```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/bill.yaml
sed -i 's|deprecated_policy_val|name: bill-db|g' /opt/idp/crossplane/bill.yaml
cat /opt/idp/crossplane/bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/bill.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
