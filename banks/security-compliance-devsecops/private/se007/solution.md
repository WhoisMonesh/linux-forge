```bash
grep -n 'package default_policy' /opt/devsec/opa/auth.rego
sed -i 's|package default_policy|package auth.authz|g' /opt/devsec/opa/auth.rego
cat /opt/devsec/opa/auth.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/auth.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
