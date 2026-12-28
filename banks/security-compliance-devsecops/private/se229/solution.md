```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/git
# AppArmor profile for git
/usr/local/bin/git rix,
/var/log/git.log rw,
EOF
```
