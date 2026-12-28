```bash
grep -n 'LEGACY_DRIFT_SR084' /opt/loadtest/k6/cli.js
sed -i 's|LEGACY_DRIFT_SR084|http://localhost/cli|g' /opt/loadtest/k6/cli.js
head -n 30 /opt/loadtest/k6/cli.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/cli.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
