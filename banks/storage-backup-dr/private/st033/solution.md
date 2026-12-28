```bash
grep -n 'LEGACY_DRIFT_ST033' /etc/zfs/conf.d/evt.conf
sed -i 's|LEGACY_DRIFT_ST033|tank/evt|g' /etc/zfs/conf.d/evt.conf
cat /etc/zfs/conf.d/evt.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/evt.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST033`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
