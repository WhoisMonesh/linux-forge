```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/argocd.key -out /etc/ssl/certs/argocd.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for argocd`. Executing this command enforces the required configuration cleanly.
