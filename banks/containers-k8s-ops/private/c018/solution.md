```bash
mkdir -p /opt/dockerfiles/envoy-proxy
cat <<'EOF' > /opt/dockerfiles/envoy-proxy/Dockerfile
FROM envoyproxy/envoy:v1.31
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```
