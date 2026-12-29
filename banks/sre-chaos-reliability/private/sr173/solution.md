```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/hr.yaml
sed -i 's|deprecated_slo_val|service: hr|g' /opt/sre/budgets/hr.yaml
cat /opt/sre/budgets/hr.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/hr.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
