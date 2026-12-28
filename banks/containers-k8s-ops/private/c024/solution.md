```bash
mkdir -p /opt/dockerfiles/minio-obj
cat <<'EOF' > /opt/dockerfiles/minio-obj/Dockerfile
FROM minio/minio:latest
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```
