```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/grafana.key -out /etc/ssl/certs/grafana.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for grafana`. Executing this command enforces the required configuration cleanly.
