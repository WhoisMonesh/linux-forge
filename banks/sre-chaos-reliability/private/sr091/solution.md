```bash
grep -n 'LEGACY_DRIFT_SR091' /opt/loadtest/k6/dns.js
sed -i 's|LEGACY_DRIFT_SR091|http://localhost/dns|g' /opt/loadtest/k6/dns.js
head -n 30 /opt/loadtest/k6/dns.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/dns.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
