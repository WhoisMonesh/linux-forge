```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/cache.md
sed -i 's|slo_budget_unbounded|Runbook: cache|g' /opt/sre/runbooks/cache.md
cat /opt/sre/runbooks/cache.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cache.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
