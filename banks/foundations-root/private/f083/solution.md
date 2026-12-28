```bash
sha256sum /etc/os-release > /root/os.sha256
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SHA-256 Digest of /etc/os-release`. Executing this command enforces the required configuration cleanly.
