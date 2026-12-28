```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/img.conf
d /run/img 0750 root root 1d
EOF
```
