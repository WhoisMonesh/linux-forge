```bash
grep -n 'LEGACY_DRIFT_SR100' /opt/loadtest/k6/flag.js
sed -i 's|LEGACY_DRIFT_SR100|http://localhost/flag|g' /opt/loadtest/k6/flag.js
head -n 30 /opt/loadtest/k6/flag.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/flag.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
