```bash
grep -n 'LEGACY_DRIFT_ST001' /etc/zfs/conf.d/acct.conf
sed -i 's|LEGACY_DRIFT_ST001|tank/acct|g' /etc/zfs/conf.d/acct.conf
cat /etc/zfs/conf.d/acct.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/acct.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
