```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/consul.key -out /etc/ssl/certs/consul.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for consul`. Executing this command enforces the required configuration cleanly.
