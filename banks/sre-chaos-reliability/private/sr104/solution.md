```bash
grep -n 'LEGACY_DRIFT_SR104' /opt/loadtest/k6/geo.js
sed -i 's|LEGACY_DRIFT_SR104|http://localhost/geo|g' /opt/loadtest/k6/geo.js
head -n 30 /opt/loadtest/k6/geo.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/geo.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
