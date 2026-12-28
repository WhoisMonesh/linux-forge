```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/log.conf
d /run/log 0750 root root 1d
EOF
```
