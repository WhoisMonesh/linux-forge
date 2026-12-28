```bash
grep -n 'package legacy_se051' /opt/devsec/opa/idx.rego
sed -i 's|package legacy_se051|package idx.authz|g' /opt/devsec/opa/idx.rego
cat /opt/devsec/opa/idx.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/idx.rego` contained a drifted/misconfigured value (`package legacy_se051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
