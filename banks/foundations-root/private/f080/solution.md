```bash
sha256sum /etc/group > /root/group.sha256
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SHA-256 Digest of /etc/group`. Executing this command enforces the required configuration cleanly.
