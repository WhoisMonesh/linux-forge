```bash
grep -n 'package legacy_se005' /opt/devsec/opa/app.rego
sed -i 's|package legacy_se005|package app.authz|g' /opt/devsec/opa/app.rego
cat /opt/devsec/opa/app.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/app.rego` contained a drifted/misconfigured value (`package legacy_se005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
