```bash
grep -n 'package legacy_se001' /opt/devsec/opa/acct.rego
sed -i 's|package legacy_se001|package acct.authz|g' /opt/devsec/opa/acct.rego
cat /opt/devsec/opa/acct.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/acct.rego` contained a drifted/misconfigured value (`package legacy_se001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
