```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/edge.md
sed -i 's|slo_budget_unbounded|Runbook: edge|g' /opt/sre/runbooks/edge.md
cat /opt/sre/runbooks/edge.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/edge.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
