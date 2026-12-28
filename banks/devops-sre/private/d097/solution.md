```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/gitlab.key -out /etc/ssl/certs/gitlab.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for gitlab`. Executing this command enforces the required configuration cleanly.
