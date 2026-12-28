```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/app.conf
d /run/app 0750 root root 1d
EOF
```
