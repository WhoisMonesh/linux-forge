```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/calc.yaml
sed -i 's|deprecated_policy_val|team: calc|g' /opt/idp/finops/calc.yaml
cat /opt/idp/finops/calc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/calc.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
