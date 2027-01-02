```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/bill.md
sed -i 's|slo_budget_unbounded|Runbook: bill|g' /opt/sre/runbooks/bill.md
cat /opt/sre/runbooks/bill.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/bill.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
