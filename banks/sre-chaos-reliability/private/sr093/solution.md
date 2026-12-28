```bash
grep -n 'LEGACY_DRIFT_SR093' /opt/loadtest/k6/edge.js
sed -i 's|LEGACY_DRIFT_SR093|http://localhost/edge|g' /opt/loadtest/k6/edge.js
head -n 30 /opt/loadtest/k6/edge.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/edge.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
