```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/sudo-audit.sh
#!/usr/bin/env bash
/etc/sudoers
EOF
chmod +x /usr/local/bin/sudo-audit.sh
```
