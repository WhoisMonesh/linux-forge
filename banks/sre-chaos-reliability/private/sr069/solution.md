```bash
grep -n 'LEGACY_DRIFT_SR069' /opt/loadtest/k6/auth.js
sed -i 's|LEGACY_DRIFT_SR069|http://localhost/auth|g' /opt/loadtest/k6/auth.js
head -n 30 /opt/loadtest/k6/auth.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/auth.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
