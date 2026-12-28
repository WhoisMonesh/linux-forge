```bash
mkdir -p /opt/dockerfiles/dotnet-api
cat <<'EOF' > /opt/dockerfiles/dotnet-api/Dockerfile
FROM mcr.microsoft.com/dotnet/aspnet:8.0
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```
