```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/billing.key -out /etc/ssl/certs/billing.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for billing`. Executing this command enforces the required configuration cleanly.
