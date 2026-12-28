```bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/container-op
container-op ALL=(ALL) NOPASSWD:/usr/bin/docker
EOF
chmod 0440 /etc/sudoers.d/container-op
```
