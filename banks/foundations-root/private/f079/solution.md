```bash
sha256sum /etc/passwd > /root/passwd.sha256
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SHA-256 Digest of /etc/passwd`. Executing this command enforces the required configuration cleanly.
