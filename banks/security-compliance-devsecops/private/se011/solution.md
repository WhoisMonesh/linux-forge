```bash
grep -n 'package legacy_se011' /opt/devsec/opa/bill.rego
sed -i 's|package legacy_se011|package bill.authz|g' /opt/devsec/opa/bill.rego
cat /opt/devsec/opa/bill.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/bill.rego` contained a drifted/misconfigured value (`package legacy_se011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
