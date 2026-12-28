```bash
grep -n 'package legacy_se049' /opt/devsec/opa/hr.rego
sed -i 's|package legacy_se049|package hr.authz|g' /opt/devsec/opa/hr.rego
cat /opt/devsec/opa/hr.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/hr.rego` contained a drifted/misconfigured value (`package legacy_se049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
