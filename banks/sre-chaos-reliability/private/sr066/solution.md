```bash
grep -n 'LEGACY_DRIFT_SR066' /opt/loadtest/k6/api.js
sed -i 's|LEGACY_DRIFT_SR066|http://localhost/api|g' /opt/loadtest/k6/api.js
head -n 30 /opt/loadtest/k6/api.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/api.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
