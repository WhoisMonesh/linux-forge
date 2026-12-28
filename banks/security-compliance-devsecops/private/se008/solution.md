```bash
grep -n 'package legacy_se008' /opt/devsec/opa/auto.rego
sed -i 's|package legacy_se008|package auto.authz|g' /opt/devsec/opa/auto.rego
cat /opt/devsec/opa/auto.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/auto.rego` contained a drifted/misconfigured value (`package legacy_se008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
