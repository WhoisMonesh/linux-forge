```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/pkg-audit.sh
#!/usr/bin/env bash
apt list
EOF
chmod +x /usr/local/bin/pkg-audit.sh
```
