```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/port-audit.sh
#!/usr/bin/env bash
ss -tulpn
EOF
chmod +x /usr/local/bin/port-audit.sh
```
