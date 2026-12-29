```bash
grep -n 'old_mount_opt' /etc/fstab.d/mount-02.conf
sed -i 's|old_mount_opt|/mnt/store-02|g' /etc/fstab.d/mount-02.conf
cat /etc/fstab.d/mount-02.conf
```

**Root cause & fix:** The pre-staged file `/etc/fstab.d/mount-02.conf` contained a drifted/misconfigured value (`old_mount_opt`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
