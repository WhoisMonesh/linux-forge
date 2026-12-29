```bash
grep -n 'package default_policy' /opt/devsec/opa/core.rego
sed -i 's|package default_policy|package core.authz|g' /opt/devsec/opa/core.rego
cat /opt/devsec/opa/core.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/core.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
