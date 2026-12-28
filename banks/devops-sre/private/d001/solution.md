```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/disk-alert.sh
#!/usr/bin/env bash
df -h
EOF
chmod +x /usr/local/bin/disk-alert.sh
```
