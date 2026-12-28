```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/keycloak.key -out /etc/ssl/certs/keycloak.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for keycloak`. Executing this command enforces the required configuration cleanly.
