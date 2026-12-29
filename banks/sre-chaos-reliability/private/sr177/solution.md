```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/ing.yaml
sed -i 's|deprecated_slo_val|service: ing|g' /opt/sre/budgets/ing.yaml
cat /opt/sre/budgets/ing.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/ing.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
