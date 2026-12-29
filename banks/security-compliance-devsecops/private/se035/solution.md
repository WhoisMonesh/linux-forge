```bash
grep -n 'package default_policy' /opt/devsec/opa/fed.rego
sed -i 's|package default_policy|package fed.authz|g' /opt/devsec/opa/fed.rego
cat /opt/devsec/opa/fed.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/fed.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
