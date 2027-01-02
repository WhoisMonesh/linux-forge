```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/job.md
sed -i 's|slo_budget_unbounded|Game Day: job|g' /opt/sre/gameday/job.md
cat /opt/sre/gameday/job.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/job.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
