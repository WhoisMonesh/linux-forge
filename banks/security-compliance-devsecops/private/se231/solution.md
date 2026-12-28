```bash
grep -n 'LEGACY_DRIFT_SE231' /etc/apparmor.d/local/grpc
sed -i 's|LEGACY_DRIFT_SE231|/usr/local/bin/grpc|g' /etc/apparmor.d/local/grpc
cat /etc/apparmor.d/local/grpc
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/grpc` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
