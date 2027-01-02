```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/boot.md
sed -i 's|slo_budget_unbounded|Runbook: boot|g' /opt/sre/runbooks/boot.md
cat /opt/sre/runbooks/boot.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/boot.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
