```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/rollback-link.sh
#!/usr/bin/env bash
readlink
EOF
chmod +x /usr/local/bin/rollback-link.sh
```
