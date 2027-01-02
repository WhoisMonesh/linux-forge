```bash
grep -n 'slo_budget_unbounded' /opt/loadtest/k6/meta.js
sed -i 's|slo_budget_unbounded|http://localhost/meta|g' /opt/loadtest/k6/meta.js
head -n 30 /opt/loadtest/k6/meta.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/meta.js` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
