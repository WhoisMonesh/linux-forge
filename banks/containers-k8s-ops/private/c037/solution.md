```bash
mkdir -p /opt/compose/jenkins-agent
cat <<'EOF' > /opt/compose/jenkins-agent/docker-compose.yml
services:
  jenkins-agent:
    image: nginx:1.27-alpine
    restart: unless-stopped
EOF
```
