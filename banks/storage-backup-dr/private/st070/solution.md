```bash
grep -n 'LEGACY_DRIFT_ST070' /etc/mdadm/conf.d/auto.conf
sed -i 's|LEGACY_DRIFT_ST070|/dev/md/auto|g' /etc/mdadm/conf.d/auto.conf
cat /etc/mdadm/conf.d/auto.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/auto.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
