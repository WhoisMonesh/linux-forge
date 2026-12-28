```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/flow.conf
d /run/flow 0750 root root 1d
EOF
```
