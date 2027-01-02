```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/geo.md
sed -i 's|slo_budget_unbounded|Runbook: geo|g' /opt/sre/runbooks/geo.md
cat /opt/sre/runbooks/geo.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/geo.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
