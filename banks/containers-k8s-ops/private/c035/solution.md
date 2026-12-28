```bash
mkdir -p /opt/compose/gitlab-runner
cat <<'EOF' > /opt/compose/gitlab-runner/docker-compose.yml
services:
  gitlab-runner:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```
