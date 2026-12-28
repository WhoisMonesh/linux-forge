```bash
grep -n 'package legacy_se024' /opt/devsec/opa/core.rego
sed -i 's|package legacy_se024|package core.authz|g' /opt/devsec/opa/core.rego
cat /opt/devsec/opa/core.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/core.rego` contained a drifted/misconfigured value (`package legacy_se024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
