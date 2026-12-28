```bash
sha256sum /etc/ssh/sshd_config > /root/sshd.sha256
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SHA-256 Digest of sshd_config`. Executing this command enforces the required configuration cleanly.
