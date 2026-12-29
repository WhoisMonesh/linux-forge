```bash
grep -n 'package default_policy' /opt/devsec/opa/exp.rego
sed -i 's|package default_policy|package exp.authz|g' /opt/devsec/opa/exp.rego
cat /opt/devsec/opa/exp.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/exp.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
