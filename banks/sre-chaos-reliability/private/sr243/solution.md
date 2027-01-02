```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/kiosk.md
sed -i 's|slo_budget_unbounded|Runbook: kiosk|g' /opt/sre/runbooks/kiosk.md
cat /opt/sre/runbooks/kiosk.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/kiosk.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
