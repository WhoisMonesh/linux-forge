```bash
sha256sum /etc/nginx/nginx.conf > /root/nginx.sha256
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SHA-256 Digest of nginx.conf`. Executing this command enforces the required configuration cleanly.
