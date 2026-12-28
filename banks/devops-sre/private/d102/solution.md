```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/kafka.key -out /etc/ssl/certs/kafka.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for kafka`. Executing this command enforces the required configuration cleanly.
