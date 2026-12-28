```bash
grep -n 'LEGACY_DRIFT_SR113' /opt/loadtest/k6/idx.js
sed -i 's|LEGACY_DRIFT_SR113|http://localhost/idx|g' /opt/loadtest/k6/idx.js
head -n 30 /opt/loadtest/k6/idx.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/idx.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
