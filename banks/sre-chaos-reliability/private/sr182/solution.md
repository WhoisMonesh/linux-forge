```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/log.yaml
sed -i 's|deprecated_slo_val|service: log|g' /opt/sre/budgets/log.yaml
cat /opt/sre/budgets/log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/log.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
