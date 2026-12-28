```bash
grep -n 'LEGACY_DRIFT_SR072' /opt/loadtest/k6/batch.js
sed -i 's|LEGACY_DRIFT_SR072|http://localhost/batch|g' /opt/loadtest/k6/batch.js
head -n 30 /opt/loadtest/k6/batch.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/batch.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
