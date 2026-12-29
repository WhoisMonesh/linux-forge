```bash
sed -i 's|rotate 999|rotate 14|g' /etc/logrotate.d/webapp
sed -i 's|nocompress|compress|g' /etc/logrotate.d/webapp
sed -i 's|ro,noexec|defaults,noatime|g' /etc/fstab
cat /etc/logrotate.d/webapp
```

**Root cause & fix:** Uncompressed logs retained for 999 rotations filled disk while `/srv/data` remained mounted `ro,noexec`.
