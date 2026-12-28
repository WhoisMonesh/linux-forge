```bash
grep -n 'LEGACY_DRIFT_ST011' /etc/zfs/conf.d/bill.conf
sed -i 's|LEGACY_DRIFT_ST011|tank/bill|g' /etc/zfs/conf.d/bill.conf
cat /etc/zfs/conf.d/bill.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/bill.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
