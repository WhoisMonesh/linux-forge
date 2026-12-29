```bash
grep -n 'package default_policy' /opt/devsec/opa/ci.rego
sed -i 's|package default_policy|package ci.authz|g' /opt/devsec/opa/ci.rego
cat /opt/devsec/opa/ci.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/ci.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
