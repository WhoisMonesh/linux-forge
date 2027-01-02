```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/gql.md
sed -i 's|slo_budget_unbounded|Runbook: gql|g' /opt/sre/runbooks/gql.md
cat /opt/sre/runbooks/gql.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/gql.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
