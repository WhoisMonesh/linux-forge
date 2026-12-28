```bash
grep -n 'package legacy_se061' /opt/devsec/opa/mesh.rego
sed -i 's|package legacy_se061|package mesh.authz|g' /opt/devsec/opa/mesh.rego
cat /opt/devsec/opa/mesh.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/mesh.rego` contained a drifted/misconfigured value (`package legacy_se061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
