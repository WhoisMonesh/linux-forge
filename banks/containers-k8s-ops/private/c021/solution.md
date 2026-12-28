```bash
mkdir -p /opt/dockerfiles/busybox-init
cat <<'EOF' > /opt/dockerfiles/busybox-init/Dockerfile
FROM busybox:1.37
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```
