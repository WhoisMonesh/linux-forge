```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/mount-check.sh
#!/usr/bin/env bash
findmnt
EOF
chmod +x /usr/local/bin/mount-check.sh
```
