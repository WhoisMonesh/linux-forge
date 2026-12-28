```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/docs.key -out /etc/ssl/certs/docs.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for docs`. Executing this command enforces the required configuration cleanly.
