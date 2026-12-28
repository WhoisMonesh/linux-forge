```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/meta.conf
d /run/meta 0750 root root 1d
EOF
```
