```bash
grep -n 'package legacy_se036' /opt/devsec/opa/file.rego
sed -i 's|package legacy_se036|package file.authz|g' /opt/devsec/opa/file.rego
cat /opt/devsec/opa/file.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/file.rego` contained a drifted/misconfigured value (`package legacy_se036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
