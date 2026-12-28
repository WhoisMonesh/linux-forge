```bash
grep -n 'LEGACY_DRIFT_I025' /etc/fstab.d/mount-05.conf
sed -i 's|LEGACY_DRIFT_I025|/mnt/store-05|g' /etc/fstab.d/mount-05.conf
cat /etc/fstab.d/mount-05.conf
```

**Root cause & fix:** The pre-staged file `/etc/fstab.d/mount-05.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_I025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
