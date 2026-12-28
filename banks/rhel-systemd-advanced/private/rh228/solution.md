```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/geo.conf
d /run/geo 0750 root root 1d
EOF
```
