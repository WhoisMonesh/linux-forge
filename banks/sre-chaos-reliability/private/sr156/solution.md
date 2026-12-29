```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/etl.yaml
sed -i 's|deprecated_slo_val|service: etl|g' /opt/sre/budgets/etl.yaml
cat /opt/sre/budgets/etl.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/etl.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
