```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/hr.conf
d /run/hr 0750 root root 1d
EOF
```
