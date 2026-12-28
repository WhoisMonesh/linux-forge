```bash
grep -n 'package legacy_se047' /opt/devsec/opa/ha.rego
sed -i 's|package legacy_se047|package ha.authz|g' /opt/devsec/opa/ha.rego
cat /opt/devsec/opa/ha.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/ha.rego` contained a drifted/misconfigured value (`package legacy_se047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
