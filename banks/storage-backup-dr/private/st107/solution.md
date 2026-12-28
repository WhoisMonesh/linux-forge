```bash
grep -n 'LEGACY_DRIFT_ST107' /etc/mdadm/conf.d/grpc.conf
sed -i 's|LEGACY_DRIFT_ST107|/dev/md/grpc|g' /etc/mdadm/conf.d/grpc.conf
cat /etc/mdadm/conf.d/grpc.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/grpc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST107`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
