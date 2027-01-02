```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/blob.md
sed -i 's|slo_budget_unbounded|Runbook: blob|g' /opt/sre/runbooks/blob.md
cat /opt/sre/runbooks/blob.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/blob.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
