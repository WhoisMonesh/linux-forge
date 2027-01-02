```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/adm.md
sed -i 's|slo_budget_unbounded|Runbook: adm|g' /opt/sre/runbooks/adm.md
cat /opt/sre/runbooks/adm.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/adm.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
