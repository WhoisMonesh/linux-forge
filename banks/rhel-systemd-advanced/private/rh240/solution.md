```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/inv.conf
d /run/inv 0750 root root 1d
EOF
```
