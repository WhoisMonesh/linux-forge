```bash
grep -n 'LEGACY_DRIFT_RH107' /etc/systemd/system/watch-grpc.path
sed -i 's|LEGACY_DRIFT_RH107|PathChanged=/opt/watch/grpc|g' /etc/systemd/system/watch-grpc.path
cat /etc/systemd/system/watch-grpc.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-grpc.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH107`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
