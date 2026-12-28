```bash
grep -n 'LEGACY_DRIFT_SR082' /opt/loadtest/k6/chat.js
sed -i 's|LEGACY_DRIFT_SR082|http://localhost/chat|g' /opt/loadtest/k6/chat.js
head -n 30 /opt/loadtest/k6/chat.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/chat.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
