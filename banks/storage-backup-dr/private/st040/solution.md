```bash
grep -n 'LEGACY_DRIFT_ST040' /etc/zfs/conf.d/form.conf
sed -i 's|LEGACY_DRIFT_ST040|tank/form|g' /etc/zfs/conf.d/form.conf
cat /etc/zfs/conf.d/form.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/form.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST040`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
