```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/user-audit.sh
#!/usr/bin/env bash
/etc/passwd
EOF
chmod +x /usr/local/bin/user-audit.sh
```
