```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/fin.conf
d /run/fin 0750 root root 1d
EOF
```
