```bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/storage-op
storage-op ALL=(ALL) NOPASSWD:/usr/sbin/lvextend
EOF
chmod 0440 /etc/sudoers.d/storage-op
```
