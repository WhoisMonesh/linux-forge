```bash
grep -n 'slo_budget_unbounded' /opt/loadtest/k6/kiosk.js
sed -i 's|slo_budget_unbounded|http://localhost/kiosk|g' /opt/loadtest/k6/kiosk.js
head -n 30 /opt/loadtest/k6/kiosk.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/kiosk.js` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
