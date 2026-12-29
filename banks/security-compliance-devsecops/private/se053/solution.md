```bash
grep -n 'package default_policy' /opt/devsec/opa/ing.rego
sed -i 's|package default_policy|package ing.authz|g' /opt/devsec/opa/ing.rego
cat /opt/devsec/opa/ing.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/ing.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
