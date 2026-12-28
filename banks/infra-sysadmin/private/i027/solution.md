```bash
grep -n 'LEGACY_DRIFT_I027' /etc/fstab.d/mount-07.conf
sed -i 's|LEGACY_DRIFT_I027|/mnt/store-07|g' /etc/fstab.d/mount-07.conf
cat /etc/fstab.d/mount-07.conf
```

**Root cause & fix:** The pre-staged file `/etc/fstab.d/mount-07.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_I027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
