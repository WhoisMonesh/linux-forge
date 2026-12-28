```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/adm.conf
d /run/adm 0750 root root 1d
EOF
```
