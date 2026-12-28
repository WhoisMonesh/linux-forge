```bash
grep -n 'LEGACY_DRIFT_SR063' /opt/loadtest/k6/acct.js
sed -i 's|LEGACY_DRIFT_SR063|http://localhost/acct|g' /opt/loadtest/k6/acct.js
head -n 30 /opt/loadtest/k6/acct.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/acct.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
