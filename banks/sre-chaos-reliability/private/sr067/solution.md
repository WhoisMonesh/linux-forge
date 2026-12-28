```bash
grep -n 'LEGACY_DRIFT_SR067' /opt/loadtest/k6/app.js
sed -i 's|LEGACY_DRIFT_SR067|http://localhost/app|g' /opt/loadtest/k6/app.js
head -n 30 /opt/loadtest/k6/app.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/app.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
