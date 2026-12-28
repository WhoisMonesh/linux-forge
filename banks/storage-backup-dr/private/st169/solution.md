```bash
grep -n 'LEGACY_DRIFT_ST169' /etc/exports.d/grpc.exports
sed -i 's|LEGACY_DRIFT_ST169|/srv/nfs/grpc|g' /etc/exports.d/grpc.exports
cat /etc/exports.d/grpc.exports
```

**Root cause & fix:** The pre-staged file `/etc/exports.d/grpc.exports` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
