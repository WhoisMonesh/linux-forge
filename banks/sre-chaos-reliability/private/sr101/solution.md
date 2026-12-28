```bash
grep -n 'LEGACY_DRIFT_SR101' /opt/loadtest/k6/flow.js
sed -i 's|LEGACY_DRIFT_SR101|http://localhost/flow|g' /opt/loadtest/k6/flow.js
head -n 30 /opt/loadtest/k6/flow.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/flow.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
