```bash
grep -n 'LEGACY_DRIFT_I026' /etc/fstab.d/mount-06.conf
sed -i 's|LEGACY_DRIFT_I026|/mnt/store-06|g' /etc/fstab.d/mount-06.conf
cat /etc/fstab.d/mount-06.conf
```

**Root cause & fix:** The pre-staged file `/etc/fstab.d/mount-06.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_I026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
