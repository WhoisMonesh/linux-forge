```bash
grep -n 'package default_policy' /opt/devsec/opa/geo.rego
sed -i 's|package default_policy|package geo.authz|g' /opt/devsec/opa/geo.rego
cat /opt/devsec/opa/geo.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/geo.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
