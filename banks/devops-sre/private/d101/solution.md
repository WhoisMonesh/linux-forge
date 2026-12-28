```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/nexus.key -out /etc/ssl/certs/nexus.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for nexus`. Executing this command enforces the required configuration cleanly.
