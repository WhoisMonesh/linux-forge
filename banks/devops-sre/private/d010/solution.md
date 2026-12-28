```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/cert-expiry.sh
#!/usr/bin/env bash
openssl x509
EOF
chmod +x /usr/local/bin/cert-expiry.sh
```
