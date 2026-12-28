```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/kong.key -out /etc/ssl/certs/kong.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for kong`. Executing this command enforces the required configuration cleanly.
