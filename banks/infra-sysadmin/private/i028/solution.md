```bash
grep -n 'LEGACY_DRIFT_I028' /etc/fstab.d/mount-08.conf
sed -i 's|LEGACY_DRIFT_I028|/mnt/store-08|g' /etc/fstab.d/mount-08.conf
cat /etc/fstab.d/mount-08.conf
```

**Root cause & fix:** The pre-staged file `/etc/fstab.d/mount-08.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_I028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
