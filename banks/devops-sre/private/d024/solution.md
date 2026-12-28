```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/route-dump.sh
#!/usr/bin/env bash
ip route
EOF
chmod +x /usr/local/bin/route-dump.sh
```
