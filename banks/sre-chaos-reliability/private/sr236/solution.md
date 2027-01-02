```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/iam.md
sed -i 's|slo_budget_unbounded|Runbook: iam|g' /opt/sre/runbooks/iam.md
cat /opt/sre/runbooks/iam.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/iam.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
