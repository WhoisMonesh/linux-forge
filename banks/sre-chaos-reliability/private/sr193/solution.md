```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/auth.md
sed -i 's|slo_budget_unbounded|Runbook: auth|g' /opt/sre/runbooks/auth.md
cat /opt/sre/runbooks/auth.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/auth.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
