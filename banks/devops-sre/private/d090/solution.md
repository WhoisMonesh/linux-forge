```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/portal.key -out /etc/ssl/certs/portal.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for portal`. Executing this command enforces the required configuration cleanly.
