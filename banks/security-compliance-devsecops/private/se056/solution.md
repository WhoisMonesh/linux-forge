```bash
grep -n 'package default_policy' /opt/devsec/opa/key.rego
sed -i 's|package default_policy|package key.authz|g' /opt/devsec/opa/key.rego
cat /opt/devsec/opa/key.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/key.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
