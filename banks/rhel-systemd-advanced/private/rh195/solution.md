```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/bak.conf
d /run/bak 0750 root root 1d
EOF
```
