```bash
mkdir -p /opt/compose/minio-mc
cat <<'EOF' > /opt/compose/minio-mc/docker-compose.yml
services:
  minio-mc:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```
