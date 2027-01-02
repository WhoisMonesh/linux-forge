```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/mesh.md
sed -i 's|slo_budget_unbounded|Runbook: mesh|g' /opt/sre/runbooks/mesh.md
cat /opt/sre/runbooks/mesh.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/mesh.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
