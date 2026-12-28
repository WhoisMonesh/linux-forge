```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/boot.conf
d /run/boot 0750 root root 1d
EOF
```
