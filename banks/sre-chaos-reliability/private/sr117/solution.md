```bash
grep -n 'LEGACY_DRIFT_SR117' /opt/loadtest/k6/job.js
sed -i 's|LEGACY_DRIFT_SR117|http://localhost/job|g' /opt/loadtest/k6/job.js
head -n 30 /opt/loadtest/k6/job.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/job.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
