```bash
grep -n 'LEGACY_DRIFT_SR083' /opt/loadtest/k6/ci.js
sed -i 's|LEGACY_DRIFT_SR083|http://localhost/ci|g' /opt/loadtest/k6/ci.js
head -n 30 /opt/loadtest/k6/ci.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/ci.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
