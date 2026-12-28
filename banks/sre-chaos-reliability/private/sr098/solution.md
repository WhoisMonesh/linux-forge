```bash
grep -n 'LEGACY_DRIFT_SR098' /opt/loadtest/k6/file.js
sed -i 's|LEGACY_DRIFT_SR098|http://localhost/file|g' /opt/loadtest/k6/file.js
head -n 30 /opt/loadtest/k6/file.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/file.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
