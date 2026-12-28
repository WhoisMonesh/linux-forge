```bash
grep -n 'LEGACY_DRIFT_SR120' /opt/loadtest/k6/log.js
sed -i 's|LEGACY_DRIFT_SR120|http://localhost/log|g' /opt/loadtest/k6/log.js
head -n 30 /opt/loadtest/k6/log.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/log.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
