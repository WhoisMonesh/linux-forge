```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/cms.md
sed -i 's|slo_budget_unbounded|Runbook: cms|g' /opt/sre/runbooks/cms.md
cat /opt/sre/runbooks/cms.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cms.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
