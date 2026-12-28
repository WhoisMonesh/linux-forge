```bash
grep -n 'LEGACY_DRIFT_SR116' /opt/loadtest/k6/inv.js
sed -i 's|LEGACY_DRIFT_SR116|http://localhost/inv|g' /opt/loadtest/k6/inv.js
head -n 30 /opt/loadtest/k6/inv.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/inv.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
