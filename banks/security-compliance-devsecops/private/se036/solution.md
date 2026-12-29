```bash
grep -n 'package default_policy' /opt/devsec/opa/file.rego
sed -i 's|package default_policy|package file.authz|g' /opt/devsec/opa/file.rego
cat /opt/devsec/opa/file.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/file.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
