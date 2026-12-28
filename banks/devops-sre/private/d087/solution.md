```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/auth.key -out /etc/ssl/certs/auth.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for auth`. Executing this command enforces the required configuration cleanly.
