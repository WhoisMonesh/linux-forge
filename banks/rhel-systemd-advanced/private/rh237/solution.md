```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/idx.conf
d /run/idx 0750 root root 1d
EOF
```
