```bash
grep -n 'package legacy_se009' /opt/devsec/opa/bak.rego
sed -i 's|package legacy_se009|package bak.authz|g' /opt/devsec/opa/bak.rego
cat /opt/devsec/opa/bak.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/bak.rego` contained a drifted/misconfigured value (`package legacy_se009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
