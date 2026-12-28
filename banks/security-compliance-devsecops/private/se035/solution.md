```bash
grep -n 'package legacy_se035' /opt/devsec/opa/fed.rego
sed -i 's|package legacy_se035|package fed.authz|g' /opt/devsec/opa/fed.rego
cat /opt/devsec/opa/fed.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/fed.rego` contained a drifted/misconfigured value (`package legacy_se035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
