```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cli
# AppArmor profile for cli
/usr/local/bin/cli rix,
/var/log/cli.log rw,
EOF
```
