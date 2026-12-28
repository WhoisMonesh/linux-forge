```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/arch.conf
d /run/arch 0750 root root 1d
EOF
```
