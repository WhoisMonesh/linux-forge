```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cdn.conf
d /run/cdn 0750 root root 1d
EOF
```
