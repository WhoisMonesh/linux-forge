```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/cart.md
sed -i 's|slo_budget_unbounded|Runbook: cart|g' /opt/sre/runbooks/cart.md
cat /opt/sre/runbooks/cart.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cart.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
