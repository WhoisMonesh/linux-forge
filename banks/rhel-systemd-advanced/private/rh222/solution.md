```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/file.conf
d /run/file 0750 root root 1d
EOF
```
