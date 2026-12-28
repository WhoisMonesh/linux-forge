```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/db.conf
d /run/db 0750 root root 1d
EOF
```
