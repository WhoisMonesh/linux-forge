```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/cart.md
sed -i 's|slo_budget_unbounded|Game Day: cart|g' /opt/sre/gameday/cart.md
cat /opt/sre/gameday/cart.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/cart.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
