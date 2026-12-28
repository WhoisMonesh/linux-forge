```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/alert.conf
d /run/alert 0750 root root 1d
EOF
```
