```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/fed.md
sed -i 's|slo_budget_unbounded|Runbook: fed|g' /opt/sre/runbooks/fed.md
cat /opt/sre/runbooks/fed.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/fed.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
