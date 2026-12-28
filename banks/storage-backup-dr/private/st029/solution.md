```bash
grep -n 'LEGACY_DRIFT_ST029' /etc/zfs/conf.d/dns.conf
sed -i 's|LEGACY_DRIFT_ST029|tank/dns|g' /etc/zfs/conf.d/dns.conf
cat /etc/zfs/conf.d/dns.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/dns.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
