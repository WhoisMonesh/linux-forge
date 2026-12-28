```bash
grep -n 'package legacy_se027' /opt/devsec/opa/data.rego
sed -i 's|package legacy_se027|package data.authz|g' /opt/devsec/opa/data.rego
cat /opt/devsec/opa/data.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/data.rego` contained a drifted/misconfigured value (`package legacy_se027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
