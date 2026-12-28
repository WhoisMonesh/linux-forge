```bash
grep -n 'package legacy_se056' /opt/devsec/opa/key.rego
sed -i 's|package legacy_se056|package key.authz|g' /opt/devsec/opa/key.rego
cat /opt/devsec/opa/key.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/key.rego` contained a drifted/misconfigured value (`package legacy_se056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
