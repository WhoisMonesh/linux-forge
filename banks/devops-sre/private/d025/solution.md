```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/ufw-dump.sh
#!/usr/bin/env bash
ufw status
EOF
chmod +x /usr/local/bin/ufw-dump.sh
```
