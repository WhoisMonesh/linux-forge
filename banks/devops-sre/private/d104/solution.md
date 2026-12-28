```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/redis.key -out /etc/ssl/certs/redis.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for redis`. Executing this command enforces the required configuration cleanly.
