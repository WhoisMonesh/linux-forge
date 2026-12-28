```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cache.conf
d /run/cache 0750 root root 1d
EOF
```
