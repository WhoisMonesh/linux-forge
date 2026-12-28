```bash
grep -n 'package legacy_se016' /opt/devsec/opa/calc.rego
sed -i 's|package legacy_se016|package calc.authz|g' /opt/devsec/opa/calc.rego
cat /opt/devsec/opa/calc.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/calc.rego` contained a drifted/misconfigured value (`package legacy_se016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
