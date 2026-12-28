```bash
grep -n 'LEGACY_DRIFT_ST231' /etc/samba/conf.d/grpc.conf
sed -i 's|LEGACY_DRIFT_ST231|path = /srv/smb/grpc|g' /etc/samba/conf.d/grpc.conf
cat /etc/samba/conf.d/grpc.conf
```

**Root cause & fix:** The pre-staged file `/etc/samba/conf.d/grpc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
