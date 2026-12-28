```bash
sha256sum /etc/fstab > /root/fstab.sha256
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SHA-256 Digest of /etc/fstab`. Executing this command enforces the required configuration cleanly.
