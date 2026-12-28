```bash
grep -n 'LEGACY_DRIFT_SR078' /opt/loadtest/k6/calc.js
sed -i 's|LEGACY_DRIFT_SR078|http://localhost/calc|g' /opt/loadtest/k6/calc.js
head -n 30 /opt/loadtest/k6/calc.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/calc.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
