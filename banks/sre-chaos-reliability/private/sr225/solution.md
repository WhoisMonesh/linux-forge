```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/flow.md
sed -i 's|slo_budget_unbounded|Runbook: flow|g' /opt/sre/runbooks/flow.md
cat /opt/sre/runbooks/flow.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/flow.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
