```bash
grep -n 'LEGACY_DRIFT_SR124' /opt/loadtest/k6/meta.js
sed -i 's|LEGACY_DRIFT_SR124|http://localhost/meta|g' /opt/loadtest/k6/meta.js
head -n 30 /opt/loadtest/k6/meta.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/meta.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
