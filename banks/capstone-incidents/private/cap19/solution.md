```bash
sed -i 's|LimitNOFILE=1024|LimitNOFILE=65536|g' /etc/systemd/system/edge-api.service
sed -i 's|worker_connections 128;|worker_connections 4096;|g' /etc/nginx/conf.d/limits.conf
sysctl -w fs.file-max=2097152
```

**Root cause & fix:** Default low descriptor limits (`1024`, `128`, `65535`) starved concurrent socket allocations.
