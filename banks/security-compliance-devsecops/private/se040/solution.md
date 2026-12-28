```bash
grep -n 'package legacy_se040' /opt/devsec/opa/form.rego
sed -i 's|package legacy_se040|package form.authz|g' /opt/devsec/opa/form.rego
cat /opt/devsec/opa/form.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/form.rego` contained a drifted/misconfigured value (`package legacy_se040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
