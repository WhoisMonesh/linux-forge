```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/calc.conf
d /run/calc 0750 root root 1d
EOF
```
