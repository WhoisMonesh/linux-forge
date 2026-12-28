```bash
grep -n 'LEGACY_DRIFT_I021' /etc/fstab.d/mount-01.conf
sed -i 's|LEGACY_DRIFT_I021|/mnt/store-01|g' /etc/fstab.d/mount-01.conf
cat /etc/fstab.d/mount-01.conf
```

**Root cause & fix:** The pre-staged file `/etc/fstab.d/mount-01.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_I021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
