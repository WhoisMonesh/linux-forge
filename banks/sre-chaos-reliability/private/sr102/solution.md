```bash
grep -n 'LEGACY_DRIFT_SR102' /opt/loadtest/k6/form.js
sed -i 's|LEGACY_DRIFT_SR102|http://localhost/form|g' /opt/loadtest/k6/form.js
head -n 30 /opt/loadtest/k6/form.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/form.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
