```bash
grep -n 'package legacy_se019' /opt/devsec/opa/cert.rego
sed -i 's|package legacy_se019|package cert.authz|g' /opt/devsec/opa/cert.rego
cat /opt/devsec/opa/cert.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/cert.rego` contained a drifted/misconfigured value (`package legacy_se019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
