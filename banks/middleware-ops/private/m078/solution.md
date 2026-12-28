```bash
mkdir -p /etc/security/limits.d
cat <<'EOF' > /etc/security/limits.d/redis.conf
redis soft nofile 32768
EOF
```
