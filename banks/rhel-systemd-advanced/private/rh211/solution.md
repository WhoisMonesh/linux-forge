```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/crm.conf
d /run/crm 0750 root root 1d
EOF
```
