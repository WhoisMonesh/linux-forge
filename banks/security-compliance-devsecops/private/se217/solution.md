```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/edge
# AppArmor profile for edge
/usr/local/bin/edge rix,
/var/log/edge.log rw,
EOF
```
