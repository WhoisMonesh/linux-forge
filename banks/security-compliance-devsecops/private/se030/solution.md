```bash
grep -n 'package legacy_se030' /opt/devsec/opa/docs.rego
sed -i 's|package legacy_se030|package docs.authz|g' /opt/devsec/opa/docs.rego
cat /opt/devsec/opa/docs.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/docs.rego` contained a drifted/misconfigured value (`package legacy_se030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
