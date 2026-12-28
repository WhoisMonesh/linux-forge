```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/traefik.key -out /etc/ssl/certs/traefik.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for traefik`. Executing this command enforces the required configuration cleanly.
