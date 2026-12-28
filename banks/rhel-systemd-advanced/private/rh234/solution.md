```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/hook.conf
d /run/hook 0750 root root 1d
EOF
```
