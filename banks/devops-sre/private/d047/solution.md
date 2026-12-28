```bash
mkdir -p /root/incidents
docker logs api-gateway > /root/incidents/inc-docker-gw.log
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Capture api-gateway Container Logs`. Executing this command enforces the required configuration cleanly.
