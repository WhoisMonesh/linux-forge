```bash
mkdir -p /opt/dockerfiles/java-svc
cat <<'EOF' > /opt/dockerfiles/java-svc/Dockerfile
FROM eclipse-temurin:21-jre-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```
