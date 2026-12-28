```bash
grep -n 'package legacy_se012' /opt/devsec/opa/blob.rego
sed -i 's|package legacy_se012|package blob.authz|g' /opt/devsec/opa/blob.rego
cat /opt/devsec/opa/blob.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/blob.rego` contained a drifted/misconfigured value (`package legacy_se012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
