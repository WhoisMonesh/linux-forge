```bash
mkdir -p /root/incidents
docker logs metrics-agent > /root/incidents/inc-docker-mon.log
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Capture metrics-agent Container Logs`. Executing this command enforces the required configuration cleanly.
