```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/hash-verify.sh
#!/usr/bin/env bash
sha256sum
EOF
chmod +x /usr/local/bin/hash-verify.sh
```
