```bash
grep -n 'package default_policy' /opt/devsec/opa/idx.rego
sed -i 's|package default_policy|package idx.authz|g' /opt/devsec/opa/idx.rego
cat /opt/devsec/opa/idx.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/idx.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
