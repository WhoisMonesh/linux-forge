```bash
grep -n 'LEGACY_DRIFT_ED107' /etc/dovecot/conf.d/90-grpc.conf
sed -i 's|LEGACY_DRIFT_ED107|namespace grpc|g' /etc/dovecot/conf.d/90-grpc.conf
cat /etc/dovecot/conf.d/90-grpc.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-grpc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ED107`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
