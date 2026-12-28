```bash
grep -n 'LEGACY_DRIFT_ST002' /etc/zfs/conf.d/adm.conf
sed -i 's|LEGACY_DRIFT_ST002|tank/adm|g' /etc/zfs/conf.d/adm.conf
cat /etc/zfs/conf.d/adm.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/adm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
