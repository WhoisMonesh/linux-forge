```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/jenkins.key -out /etc/ssl/certs/jenkins.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for jenkins`. Executing this command enforces the required configuration cleanly.
