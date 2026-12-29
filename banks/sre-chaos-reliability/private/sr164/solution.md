```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/form.yaml
sed -i 's|deprecated_slo_val|service: form|g' /opt/sre/budgets/form.yaml
cat /opt/sre/budgets/form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/form.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
