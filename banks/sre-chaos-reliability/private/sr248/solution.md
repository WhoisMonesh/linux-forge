```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/meta.md
sed -i 's|slo_budget_unbounded|Runbook: meta|g' /opt/sre/runbooks/meta.md
cat /opt/sre/runbooks/meta.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/meta.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
