```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/map.conf
d /run/map 0750 root root 1d
EOF
```
