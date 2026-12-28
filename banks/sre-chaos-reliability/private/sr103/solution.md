```bash
grep -n 'LEGACY_DRIFT_SR103' /opt/loadtest/k6/fw.js
sed -i 's|LEGACY_DRIFT_SR103|http://localhost/fw|g' /opt/loadtest/k6/fw.js
head -n 30 /opt/loadtest/k6/fw.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/fw.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
