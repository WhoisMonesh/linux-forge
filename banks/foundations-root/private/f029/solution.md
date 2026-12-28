```bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/pkg-updater
pkg-updater ALL=(ALL) NOPASSWD:/usr/bin/apt
EOF
chmod 0440 /etc/sudoers.d/pkg-updater
```
