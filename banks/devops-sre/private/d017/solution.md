```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/docker-clean.sh
#!/usr/bin/env bash
docker ps
EOF
chmod +x /usr/local/bin/docker-clean.sh
```
