```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/ha.md
sed -i 's|slo_budget_unbounded|Runbook: ha|g' /opt/sre/runbooks/ha.md
cat /opt/sre/runbooks/ha.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/ha.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
