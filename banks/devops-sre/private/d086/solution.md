```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/api.key -out /etc/ssl/certs/api.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for api`. Executing this command enforces the required configuration cleanly.
