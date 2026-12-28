```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/fw.conf
d /run/fw 0750 root root 1d
EOF
```
