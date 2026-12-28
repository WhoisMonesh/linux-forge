```bash
grep -n 'LEGACY_DRIFT_SR108' /opt/loadtest/k6/gw.js
sed -i 's|LEGACY_DRIFT_SR108|http://localhost/gw|g' /opt/loadtest/k6/gw.js
head -n 30 /opt/loadtest/k6/gw.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/gw.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
