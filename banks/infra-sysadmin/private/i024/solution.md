```bash
grep -n 'LEGACY_DRIFT_I024' /etc/fstab.d/mount-04.conf
sed -i 's|LEGACY_DRIFT_I024|/mnt/store-04|g' /etc/fstab.d/mount-04.conf
cat /etc/fstab.d/mount-04.conf
```

**Root cause & fix:** The pre-staged file `/etc/fstab.d/mount-04.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_I024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
