```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/key.conf
d /run/key 0750 root root 1d
EOF
```
