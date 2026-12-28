```bash
grep -n 'LEGACY_DRIFT_SR081' /opt/loadtest/k6/cert.js
sed -i 's|LEGACY_DRIFT_SR081|http://localhost/cert|g' /opt/loadtest/k6/cert.js
head -n 30 /opt/loadtest/k6/cert.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/cert.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
