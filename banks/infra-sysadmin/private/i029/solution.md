```bash
grep -n 'LEGACY_DRIFT_I029' /etc/fstab.d/mount-09.conf
sed -i 's|LEGACY_DRIFT_I029|/mnt/store-09|g' /etc/fstab.d/mount-09.conf
cat /etc/fstab.d/mount-09.conf
```

**Root cause & fix:** The pre-staged file `/etc/fstab.d/mount-09.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_I029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
