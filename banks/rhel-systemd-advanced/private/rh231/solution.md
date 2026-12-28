```bash
grep -n 'LEGACY_DRIFT_RH231' /etc/tmpfiles.d/grpc.conf
sed -i 's|LEGACY_DRIFT_RH231|/run/grpc|g' /etc/tmpfiles.d/grpc.conf
cat /etc/tmpfiles.d/grpc.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/grpc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
