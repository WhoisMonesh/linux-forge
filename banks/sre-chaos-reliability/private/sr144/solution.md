```bash
grep -n 'slo_budget_unbounded' /opt/sre/budgets/chat.yaml
sed -i 's|slo_budget_unbounded|service: chat|g' /opt/sre/budgets/chat.yaml
cat /opt/sre/budgets/chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/chat.yaml` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
