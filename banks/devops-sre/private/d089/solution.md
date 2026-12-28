```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/checkout.key -out /etc/ssl/certs/checkout.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for checkout`. Executing this command enforces the required configuration cleanly.
