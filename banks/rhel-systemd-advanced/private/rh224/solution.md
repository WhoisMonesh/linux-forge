```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/flag.conf
d /run/flag 0750 root root 1d
EOF
```
