```bash
grep -n 'LEGACY_DRIFT_SR097' /opt/loadtest/k6/fed.js
sed -i 's|LEGACY_DRIFT_SR097|http://localhost/fed|g' /opt/loadtest/k6/fed.js
head -n 30 /opt/loadtest/k6/fed.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/fed.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
