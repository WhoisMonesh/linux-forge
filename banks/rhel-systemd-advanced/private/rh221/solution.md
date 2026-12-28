```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/fed.conf
d /run/fed 0750 root root 1d
EOF
```
