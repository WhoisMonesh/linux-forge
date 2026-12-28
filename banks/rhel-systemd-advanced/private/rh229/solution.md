```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/git.conf
d /run/git 0750 root root 1d
EOF
```
