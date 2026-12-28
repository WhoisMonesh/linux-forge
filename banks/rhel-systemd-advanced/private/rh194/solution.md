```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/auto.conf
d /run/auto 0750 root root 1d
EOF
```
