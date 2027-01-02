```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/form.md
sed -i 's|slo_budget_unbounded|Game Day: form|g' /opt/sre/gameday/form.md
cat /opt/sre/gameday/form.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/form.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
