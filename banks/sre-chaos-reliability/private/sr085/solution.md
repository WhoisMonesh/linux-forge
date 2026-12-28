```bash
grep -n 'LEGACY_DRIFT_SR085' /opt/loadtest/k6/cms.js
sed -i 's|LEGACY_DRIFT_SR085|http://localhost/cms|g' /opt/loadtest/k6/cms.js
head -n 30 /opt/loadtest/k6/cms.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/cms.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
