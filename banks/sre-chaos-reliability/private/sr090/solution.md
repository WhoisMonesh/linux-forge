```bash
grep -n 'LEGACY_DRIFT_SR090' /opt/loadtest/k6/db.js
sed -i 's|LEGACY_DRIFT_SR090|http://localhost/db|g' /opt/loadtest/k6/db.js
head -n 30 /opt/loadtest/k6/db.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/db.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
