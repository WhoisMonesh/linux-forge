```bash
grep -n 'LEGACY_DRIFT_SR079' /opt/loadtest/k6/cart.js
sed -i 's|LEGACY_DRIFT_SR079|http://localhost/cart|g' /opt/loadtest/k6/cart.js
head -n 30 /opt/loadtest/k6/cart.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/cart.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
