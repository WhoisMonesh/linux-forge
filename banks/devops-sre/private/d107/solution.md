```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/sentry.key -out /etc/ssl/certs/sentry.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for sentry`. Executing this command enforces the required configuration cleanly.
