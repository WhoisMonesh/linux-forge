```bash
mkdir -p /etc/security/limits.d
cat <<'EOF' > /etc/security/limits.d/pg.conf
postgres soft nofile 65536
EOF
```
