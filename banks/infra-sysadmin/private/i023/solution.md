```bash
grep -n 'LEGACY_DRIFT_I023' /etc/fstab.d/mount-03.conf
sed -i 's|LEGACY_DRIFT_I023|/mnt/store-03|g' /etc/fstab.d/mount-03.conf
cat /etc/fstab.d/mount-03.conf
```

**Root cause & fix:** The pre-staged file `/etc/fstab.d/mount-03.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_I023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
