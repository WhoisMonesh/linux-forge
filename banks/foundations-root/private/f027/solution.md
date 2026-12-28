```bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/backup-mgr
backup-mgr ALL=(ALL) NOPASSWD:/usr/bin/tar
EOF
chmod 0440 /etc/sudoers.d/backup-mgr
```
