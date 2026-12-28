```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/flow
# AppArmor profile for flow
/usr/local/bin/flow rix,
/var/log/flow.log rw,
EOF
```
