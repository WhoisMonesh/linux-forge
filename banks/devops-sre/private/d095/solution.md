```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/vault.key -out /etc/ssl/certs/vault.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for vault`. Executing this command enforces the required configuration cleanly.
