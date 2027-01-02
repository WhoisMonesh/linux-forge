```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/kiosk.yaml
sed -i 's|slo_budget_unbounded|service: kiosk|g' /opt/sre/budgets/kiosk.yaml
cat /opt/sre/budgets/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/kiosk.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
