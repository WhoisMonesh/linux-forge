```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/ha.conf
d /run/ha 0750 root root 1d
EOF
```
