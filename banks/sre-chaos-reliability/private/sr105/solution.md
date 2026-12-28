```bash
grep -n 'LEGACY_DRIFT_SR105' /opt/loadtest/k6/git.js
sed -i 's|LEGACY_DRIFT_SR105|http://localhost/git|g' /opt/loadtest/k6/git.js
head -n 30 /opt/loadtest/k6/git.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/git.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
