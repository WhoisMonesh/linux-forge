```bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/tls-renew
tls-renew ALL=(ALL) NOPASSWD:/usr/bin/openssl
EOF
chmod 0440 /etc/sudoers.d/tls-renew
```
