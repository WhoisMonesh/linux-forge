```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/arch.md
sed -i 's|slo_budget_unbounded|Runbook: arch|g' /opt/sre/runbooks/arch.md
cat /opt/sre/runbooks/arch.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/arch.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
