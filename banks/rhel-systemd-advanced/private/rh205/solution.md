```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cert.conf
d /run/cert 0750 root root 1d
EOF
```
