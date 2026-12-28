```bash
grep -n 'LEGACY_DRIFT_RH169' /etc/systemd/system/app-grpc.slice
sed -i 's|LEGACY_DRIFT_RH169|Description=Slice grpc|g' /etc/systemd/system/app-grpc.slice
cat /etc/systemd/system/app-grpc.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-grpc.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
