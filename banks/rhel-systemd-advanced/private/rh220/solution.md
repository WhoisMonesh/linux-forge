```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/exp.conf
d /run/exp 0750 root root 1d
EOF
```
