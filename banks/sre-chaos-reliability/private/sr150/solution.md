```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/cron.yaml
sed -i 's|slo_budget_unbounded|service: cron|g' /opt/sre/budgets/cron.yaml
cat /opt/sre/budgets/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/cron.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
