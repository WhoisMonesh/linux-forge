```bash
grep -n 'package legacy_se042' /opt/devsec/opa/geo.rego
sed -i 's|package legacy_se042|package geo.authz|g' /opt/devsec/opa/geo.rego
cat /opt/devsec/opa/geo.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/geo.rego` contained a drifted/misconfigured value (`package legacy_se042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
