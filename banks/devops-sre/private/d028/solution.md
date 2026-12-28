```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/secret-scan.sh
#!/usr/bin/env bash
chmod 0600
EOF
chmod +x /usr/local/bin/secret-scan.sh
```
