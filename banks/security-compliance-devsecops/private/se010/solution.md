```bash
grep -n 'package legacy_se010' /opt/devsec/opa/batch.rego
sed -i 's|package legacy_se010|package batch.authz|g' /opt/devsec/opa/batch.rego
cat /opt/devsec/opa/batch.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/batch.rego` contained a drifted/misconfigured value (`package legacy_se010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
