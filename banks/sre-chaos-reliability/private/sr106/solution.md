```bash
grep -n 'LEGACY_DRIFT_SR106' /opt/loadtest/k6/gql.js
sed -i 's|LEGACY_DRIFT_SR106|http://localhost/gql|g' /opt/loadtest/k6/gql.js
head -n 30 /opt/loadtest/k6/gql.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/gql.js` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR106`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
