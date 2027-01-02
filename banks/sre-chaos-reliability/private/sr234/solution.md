```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/hook.md
sed -i 's|slo_budget_unbounded|Runbook: hook|g' /opt/sre/runbooks/hook.md
cat /opt/sre/runbooks/hook.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/hook.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
