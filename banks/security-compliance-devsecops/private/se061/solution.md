```bash
grep -n 'package default_policy' /opt/devsec/opa/mesh.rego
sed -i 's|package default_policy|package mesh.authz|g' /opt/devsec/opa/mesh.rego
cat /opt/devsec/opa/mesh.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/mesh.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
