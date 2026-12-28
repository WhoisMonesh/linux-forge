```bash
grep -n 'LEGACY_DRIFT_ST059' /etc/zfs/conf.d/mail.conf
sed -i 's|LEGACY_DRIFT_ST059|tank/mail|g' /etc/zfs/conf.d/mail.conf
cat /etc/zfs/conf.d/mail.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/mail.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
