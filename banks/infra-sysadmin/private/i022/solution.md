```bash
grep -n 'LEGACY_DRIFT_I022' /etc/fstab.d/mount-02.conf
sed -i 's|LEGACY_DRIFT_I022|/mnt/store-02|g' /etc/fstab.d/mount-02.conf
cat /etc/fstab.d/mount-02.conf
```

**Root cause & fix:** The pre-staged file `/etc/fstab.d/mount-02.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_I022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
