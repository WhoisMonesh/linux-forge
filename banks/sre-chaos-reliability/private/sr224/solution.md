```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/flag.md
sed -i 's|slo_budget_unbounded|Runbook: flag|g' /opt/sre/runbooks/flag.md
cat /opt/sre/runbooks/flag.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/flag.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
