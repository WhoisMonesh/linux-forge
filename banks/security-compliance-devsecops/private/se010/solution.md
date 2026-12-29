```bash
grep -n 'package default_policy' /opt/devsec/opa/batch.rego
sed -i 's|package default_policy|package batch.authz|g' /opt/devsec/opa/batch.rego
cat /opt/devsec/opa/batch.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/batch.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
