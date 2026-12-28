```bash
grep -n 'LEGACY_DRIFT_SR122' /opt/loadtest/k6/map.js
sed -i 's|LEGACY_DRIFT_SR122|http://localhost/map|g' /opt/loadtest/k6/map.js
head -n 30 /opt/loadtest/k6/map.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/map.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
