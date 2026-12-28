```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/gw.conf
d /run/gw 0750 root root 1d
EOF
```
