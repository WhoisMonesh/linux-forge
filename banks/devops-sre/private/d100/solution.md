```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/harbor.key -out /etc/ssl/certs/harbor.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for harbor`. Executing this command enforces the required configuration cleanly.
