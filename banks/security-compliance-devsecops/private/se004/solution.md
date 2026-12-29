```bash
grep -n 'package default_policy' /opt/devsec/opa/api.rego
sed -i 's|package default_policy|package api.authz|g' /opt/devsec/opa/api.rego
cat /opt/devsec/opa/api.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/api.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
