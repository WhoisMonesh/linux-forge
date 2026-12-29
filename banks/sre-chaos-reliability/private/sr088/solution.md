```bash
grep -n 'deprecated_slo_val' /opt/loadtest/k6/cron.js
sed -i 's|deprecated_slo_val|http://localhost/cron|g' /opt/loadtest/k6/cron.js
head -n 30 /opt/loadtest/k6/cron.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/cron.js` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
