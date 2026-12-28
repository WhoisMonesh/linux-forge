```bash
grep -n 'LEGACY_DRIFT_ST081' /etc/mdadm/conf.d/cert.conf
sed -i 's|LEGACY_DRIFT_ST081|/dev/md/cert|g' /etc/mdadm/conf.d/cert.conf
cat /etc/mdadm/conf.d/cert.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/cert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
