```bash
grep -n 'package legacy_se028' /opt/devsec/opa/db.rego
sed -i 's|package legacy_se028|package db.authz|g' /opt/devsec/opa/db.rego
cat /opt/devsec/opa/db.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/db.rego` contained a drifted/misconfigured value (`package legacy_se028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
