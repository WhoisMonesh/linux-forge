```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/core.conf
d /run/core 0750 root root 1d
EOF
```
