```bash
sha256sum /etc/hosts > /root/hosts.sha256
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SHA-256 Digest of /etc/hosts`. Executing this command enforces the required configuration cleanly.
