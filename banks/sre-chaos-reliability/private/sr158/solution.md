```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/exp.yaml
sed -i 's|deprecated_slo_val|service: exp|g' /opt/sre/budgets/exp.yaml
cat /opt/sre/budgets/exp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/exp.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
