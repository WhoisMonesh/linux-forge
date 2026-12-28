```bash
grep -n 'LEGACY_DRIFT_SR114' /opt/loadtest/k6/img.js
sed -i 's|LEGACY_DRIFT_SR114|http://localhost/img|g' /opt/loadtest/k6/img.js
head -n 30 /opt/loadtest/k6/img.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/img.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR114`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
