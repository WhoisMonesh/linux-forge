```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/api.conf
d /run/api 0750 root root 1d
EOF
```
