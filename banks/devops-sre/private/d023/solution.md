```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/ip-dump.sh
#!/usr/bin/env bash
ip addr
EOF
chmod +x /usr/local/bin/ip-dump.sh
```
