```bash
grep -n 'package default_policy' /opt/devsec/opa/hr.rego
sed -i 's|package default_policy|package hr.authz|g' /opt/devsec/opa/hr.rego
cat /opt/devsec/opa/hr.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/hr.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
