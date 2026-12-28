```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/bill.conf
d /run/bill 0750 root root 1d
EOF
```
