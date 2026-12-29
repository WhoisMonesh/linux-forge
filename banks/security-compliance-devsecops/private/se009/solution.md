```bash
grep -n 'package default_policy' /opt/devsec/opa/bak.rego
sed -i 's|package default_policy|package bak.authz|g' /opt/devsec/opa/bak.rego
cat /opt/devsec/opa/bak.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/bak.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
