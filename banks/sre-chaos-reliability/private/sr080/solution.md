```bash
grep -n 'LEGACY_DRIFT_SR080' /opt/loadtest/k6/cdn.js
sed -i 's|LEGACY_DRIFT_SR080|http://localhost/cdn|g' /opt/loadtest/k6/cdn.js
head -n 30 /opt/loadtest/k6/cdn.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/cdn.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
