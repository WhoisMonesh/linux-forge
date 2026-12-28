```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/ci.conf
d /run/ci 0750 root root 1d
EOF
```
