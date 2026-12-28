```bash
mkdir -p /root/incidents
docker ps -a > /root/incidents/inc-docker-ps.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Container Inventory`. Executing this command enforces the required configuration cleanly.
