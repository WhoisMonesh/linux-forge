```bash
grep -n 'slo_budget_unbounded' /opt/sre/gameday/cms.md
sed -i 's|slo_budget_unbounded|Game Day: cms|g' /opt/sre/gameday/cms.md
cat /opt/sre/gameday/cms.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/cms.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
