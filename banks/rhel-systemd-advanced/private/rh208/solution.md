```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cli.conf
d /run/cli 0750 root root 1d
EOF
```
