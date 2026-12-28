```bash
mkdir -p /etc/security/limits.d
cat <<'EOF' > /etc/security/limits.d/www.conf
www-data soft nofile 65536
EOF
```
