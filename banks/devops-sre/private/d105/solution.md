```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/minio.key -out /etc/ssl/certs/minio.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for minio`. Executing this command enforces the required configuration cleanly.
