```bash
grep -n 'LEGACY_DRIFT_SR077' /opt/loadtest/k6/cache.js
sed -i 's|LEGACY_DRIFT_SR077|http://localhost/cache|g' /opt/loadtest/k6/cache.js
head -n 30 /opt/loadtest/k6/cache.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/cache.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
