```bash
mkdir -p /opt/dockerfiles/rust-gw
cat <<'EOF' > /opt/dockerfiles/rust-gw/Dockerfile
FROM rust:1.82-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```
