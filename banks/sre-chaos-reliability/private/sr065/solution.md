```bash
grep -n 'LEGACY_DRIFT_SR065' /opt/loadtest/k6/alert.js
sed -i 's|LEGACY_DRIFT_SR065|http://localhost/alert|g' /opt/loadtest/k6/alert.js
head -n 30 /opt/loadtest/k6/alert.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/alert.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
