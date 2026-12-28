```bash
grep -n 'LEGACY_DRIFT_SR092' /opt/loadtest/k6/docs.js
sed -i 's|LEGACY_DRIFT_SR092|http://localhost/docs|g' /opt/loadtest/k6/docs.js
head -n 30 /opt/loadtest/k6/docs.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/docs.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
