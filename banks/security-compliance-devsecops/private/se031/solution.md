```bash
grep -n 'package legacy_se031' /opt/devsec/opa/edge.rego
sed -i 's|package legacy_se031|package edge.authz|g' /opt/devsec/opa/edge.rego
cat /opt/devsec/opa/edge.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/edge.rego` contained a drifted/misconfigured value (`package legacy_se031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
