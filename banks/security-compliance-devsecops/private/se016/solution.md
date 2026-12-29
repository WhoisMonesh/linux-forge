```bash
grep -n 'package default_policy' /opt/devsec/opa/calc.rego
sed -i 's|package default_policy|package calc.authz|g' /opt/devsec/opa/calc.rego
cat /opt/devsec/opa/calc.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/calc.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
