```bash
grep -n 'package default_policy' /opt/devsec/opa/bill.rego
sed -i 's|package default_policy|package bill.authz|g' /opt/devsec/opa/bill.rego
cat /opt/devsec/opa/bill.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/bill.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
