```bash
grep -n 'LEGACY_DRIFT_SR115' /opt/loadtest/k6/ing.js
sed -i 's|LEGACY_DRIFT_SR115|http://localhost/ing|g' /opt/loadtest/k6/ing.js
head -n 30 /opt/loadtest/k6/ing.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/ing.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR115`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
