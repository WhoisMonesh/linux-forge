```bash
grep -n 'LEGACY_DRIFT_SR099' /opt/loadtest/k6/fin.js
sed -i 's|LEGACY_DRIFT_SR099|http://localhost/fin|g' /opt/loadtest/k6/fin.js
head -n 30 /opt/loadtest/k6/fin.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/fin.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
