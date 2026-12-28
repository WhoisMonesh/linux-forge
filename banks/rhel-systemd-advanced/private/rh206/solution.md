```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/chat.conf
d /run/chat 0750 root root 1d
EOF
```
