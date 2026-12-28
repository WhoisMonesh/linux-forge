```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/uptime-log.sh
#!/usr/bin/env bash
uptime
EOF
chmod +x /usr/local/bin/uptime-log.sh
```
