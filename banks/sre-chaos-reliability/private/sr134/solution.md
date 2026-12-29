```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/batch.yaml
sed -i 's|deprecated_slo_val|service: batch|g' /opt/sre/budgets/batch.yaml
cat /opt/sre/budgets/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/batch.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
