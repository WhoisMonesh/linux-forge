```bash
grep -n 'package default_policy' /opt/devsec/opa/gw.rego
sed -i 's|package default_policy|package gw.authz|g' /opt/devsec/opa/gw.rego
cat /opt/devsec/opa/gw.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/gw.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
