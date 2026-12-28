```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/mail.conf
d /run/mail 0750 root root 1d
EOF
```
