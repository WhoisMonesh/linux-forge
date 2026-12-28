```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/evt.conf
d /run/evt 0750 root root 1d
EOF
```
