```bash
grep -n 'package default_policy' /opt/devsec/opa/adm.rego
sed -i 's|package default_policy|package adm.authz|g' /opt/devsec/opa/adm.rego
cat /opt/devsec/opa/adm.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/adm.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
