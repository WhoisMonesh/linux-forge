```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/etl.conf
d /run/etl 0750 root root 1d
EOF
```
