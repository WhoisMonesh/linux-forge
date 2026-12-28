```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/prometheus.key -out /etc/ssl/certs/prometheus.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for prometheus`. Executing this command enforces the required configuration cleanly.
