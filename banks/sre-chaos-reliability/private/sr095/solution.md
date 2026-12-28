```bash
grep -n 'LEGACY_DRIFT_SR095' /opt/loadtest/k6/evt.js
sed -i 's|LEGACY_DRIFT_SR095|http://localhost/evt|g' /opt/loadtest/k6/evt.js
head -n 30 /opt/loadtest/k6/evt.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/evt.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
