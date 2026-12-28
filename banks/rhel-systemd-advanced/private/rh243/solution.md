```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/kiosk.conf
d /run/kiosk 0750 root root 1d
EOF
```
