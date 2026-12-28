```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/bus.conf
d /run/bus 0750 root root 1d
EOF
```
