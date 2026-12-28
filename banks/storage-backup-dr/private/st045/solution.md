```bash
grep -n 'LEGACY_DRIFT_ST045' /etc/zfs/conf.d/grpc.conf
sed -i 's|LEGACY_DRIFT_ST045|tank/grpc|g' /etc/zfs/conf.d/grpc.conf
cat /etc/zfs/conf.d/grpc.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/grpc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST045`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
