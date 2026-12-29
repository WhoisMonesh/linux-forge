```bash
grep -n 'package default_policy' /opt/devsec/opa/meta.rego
sed -i 's|package default_policy|package meta.authz|g' /opt/devsec/opa/meta.rego
cat /opt/devsec/opa/meta.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/meta.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
