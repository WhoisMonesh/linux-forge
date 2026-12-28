```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/postgres.key -out /etc/ssl/certs/postgres.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for postgres`. Executing this command enforces the required configuration cleanly.
