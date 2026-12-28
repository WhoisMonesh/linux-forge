```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/dns.conf
d /run/dns 0750 root root 1d
EOF
```
