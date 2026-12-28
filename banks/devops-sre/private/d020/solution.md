```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/sysctl-dump.sh
#!/usr/bin/env bash
sysctl -a
EOF
chmod +x /usr/local/bin/sysctl-dump.sh
```
