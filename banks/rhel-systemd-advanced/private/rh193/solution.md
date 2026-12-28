```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/auth.conf
d /run/auth 0750 root root 1d
EOF
```
