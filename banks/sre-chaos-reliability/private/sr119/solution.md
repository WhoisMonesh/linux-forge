```bash
grep -n 'LEGACY_DRIFT_SR119' /opt/loadtest/k6/kiosk.js
sed -i 's|LEGACY_DRIFT_SR119|http://localhost/kiosk|g' /opt/loadtest/k6/kiosk.js
head -n 30 /opt/loadtest/k6/kiosk.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/kiosk.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
