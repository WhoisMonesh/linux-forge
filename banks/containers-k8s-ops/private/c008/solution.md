```bash
mkdir -p /opt/dockerfiles/php-fpm
cat <<'EOF' > /opt/dockerfiles/php-fpm/Dockerfile
FROM php:8.3-fpm-alpine
USER 1000
WORKDIR /app
EXPOSE 8080
EOF
```
