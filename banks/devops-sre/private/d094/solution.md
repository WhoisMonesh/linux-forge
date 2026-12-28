```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/loki.key -out /etc/ssl/certs/loki.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for loki`. Executing this command enforces the required configuration cleanly.
