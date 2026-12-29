```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/fed.yaml
sed -i 's|deprecated_slo_val|service: fed|g' /opt/sre/budgets/fed.yaml
cat /opt/sre/budgets/fed.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/fed.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
