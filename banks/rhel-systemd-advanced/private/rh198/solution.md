```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/blob.conf
d /run/blob 0750 root root 1d
EOF
```
