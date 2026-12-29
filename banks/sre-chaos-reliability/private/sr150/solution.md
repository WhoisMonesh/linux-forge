```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/cron.yaml
sed -i 's|deprecated_slo_val|service: cron|g' /opt/sre/budgets/cron.yaml
cat /opt/sre/budgets/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cron.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
