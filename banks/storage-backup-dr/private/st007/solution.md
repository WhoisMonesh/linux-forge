```bash
grep -n 'LEGACY_DRIFT_ST007' /etc/zfs/conf.d/auth.conf
sed -i 's|LEGACY_DRIFT_ST007|tank/auth|g' /etc/zfs/conf.d/auth.conf
cat /etc/zfs/conf.d/auth.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/auth.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
