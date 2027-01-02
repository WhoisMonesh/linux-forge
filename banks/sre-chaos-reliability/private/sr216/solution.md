```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/docs.md
sed -i 's|slo_budget_unbounded|Runbook: docs|g' /opt/sre/runbooks/docs.md
cat /opt/sre/runbooks/docs.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/docs.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
