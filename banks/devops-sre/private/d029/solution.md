```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/release-link.sh
#!/usr/bin/env bash
ln -sfn
EOF
chmod +x /usr/local/bin/release-link.sh
```
