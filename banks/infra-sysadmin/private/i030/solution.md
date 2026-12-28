```bash
grep -n 'LEGACY_DRIFT_I030' /etc/fstab.d/mount-10.conf
sed -i 's|LEGACY_DRIFT_I030|/mnt/store-10|g' /etc/fstab.d/mount-10.conf
cat /etc/fstab.d/mount-10.conf
```

**Root cause & fix:** The pre-staged file `/etc/fstab.d/mount-10.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_I030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
