```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/cdn.md
sed -i 's|slo_budget_unbounded|Runbook: cdn|g' /opt/sre/runbooks/cdn.md
cat /opt/sre/runbooks/cdn.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cdn.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
