```bash
grep -n 'LEGACY_DRIFT_SR073' /opt/loadtest/k6/bill.js
sed -i 's|LEGACY_DRIFT_SR073|http://localhost/bill|g' /opt/loadtest/k6/bill.js
head -n 30 /opt/loadtest/k6/bill.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/bill.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
