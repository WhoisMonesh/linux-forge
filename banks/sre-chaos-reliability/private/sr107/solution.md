```bash
grep -n 'LEGACY_DRIFT_SR107' /opt/loadtest/k6/grpc.js
sed -i 's|LEGACY_DRIFT_SR107|http://localhost/grpc|g' /opt/loadtest/k6/grpc.js
head -n 30 /opt/loadtest/k6/grpc.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/grpc.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR107`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
