```bash
grep -n 'LEGACY_DRIFT_SR109' /opt/loadtest/k6/ha.js
sed -i 's|LEGACY_DRIFT_SR109|http://localhost/ha|g' /opt/loadtest/k6/ha.js
head -n 30 /opt/loadtest/k6/ha.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/ha.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR109`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
