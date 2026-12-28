```bash
grep -n 'LEGACY_DRIFT_SR074' /opt/loadtest/k6/blob.js
sed -i 's|LEGACY_DRIFT_SR074|http://localhost/blob|g' /opt/loadtest/k6/blob.js
head -n 30 /opt/loadtest/k6/blob.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/blob.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
