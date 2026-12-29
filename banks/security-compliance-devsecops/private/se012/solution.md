```bash
grep -n 'package default_policy' /opt/devsec/opa/blob.rego
sed -i 's|package default_policy|package blob.authz|g' /opt/devsec/opa/blob.rego
cat /opt/devsec/opa/blob.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/blob.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
