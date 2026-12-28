```bash
docker run -d --name exporter-01 -p 9101:9100 prom/node-exporter:v1.8.2
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container exporter-01` was missing or misconfigured. Applying the command restores the expected link/container state.
