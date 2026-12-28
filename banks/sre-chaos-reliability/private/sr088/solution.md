```bash
grep -n 'LEGACY_DRIFT_SR088' /opt/loadtest/k6/cron.js
sed -i 's|LEGACY_DRIFT_SR088|http://localhost/cron|g' /opt/loadtest/k6/cron.js
head -n 30 /opt/loadtest/k6/cron.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/cron.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
