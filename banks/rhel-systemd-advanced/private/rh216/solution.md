```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/docs.conf
d /run/docs 0750 root root 1d
EOF
```
