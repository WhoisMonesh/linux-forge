```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/data.conf
d /run/data 0750 root root 1d
EOF
```
