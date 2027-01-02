```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/key.md
sed -i 's|slo_budget_unbounded|Runbook: key|g' /opt/sre/runbooks/key.md
cat /opt/sre/runbooks/key.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/key.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
