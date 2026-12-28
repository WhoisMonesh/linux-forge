```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/ing.conf
d /run/ing 0750 root root 1d
EOF
```
