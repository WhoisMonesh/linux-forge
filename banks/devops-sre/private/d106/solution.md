```bash
openssl req -x509 -nodes -keyout /etc/ssl/private/kibana.key -out /etc/ssl/certs/kibana.crt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Issue Self-Signed TLS Pair for kibana`. Executing this command enforces the required configuration cleanly.
