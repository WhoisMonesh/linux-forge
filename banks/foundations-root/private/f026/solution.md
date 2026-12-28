```bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/log-reader
log-reader ALL=(ALL) NOPASSWD:/usr/bin/journalctl
EOF
chmod 0440 /etc/sudoers.d/log-reader
```
