```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/img.md
sed -i 's|slo_budget_unbounded|Runbook: img|g' /opt/sre/runbooks/img.md
cat /opt/sre/runbooks/img.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/img.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
