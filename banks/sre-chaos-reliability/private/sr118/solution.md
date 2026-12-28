```bash
grep -n 'LEGACY_DRIFT_SR118' /opt/loadtest/k6/key.js
sed -i 's|LEGACY_DRIFT_SR118|http://localhost/key|g' /opt/loadtest/k6/key.js
head -n 30 /opt/loadtest/k6/key.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/key.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
