```bash
grep -n 'slo_budget_unbounded' /opt/loadtest/k6/mail.js
sed -i 's|slo_budget_unbounded|http://localhost/mail|g' /opt/loadtest/k6/mail.js
head -n 30 /opt/loadtest/k6/mail.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/mail.js` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
