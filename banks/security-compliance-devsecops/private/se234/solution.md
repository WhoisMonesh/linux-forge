```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/hook
# AppArmor profile for hook
/usr/local/bin/hook rix,
/var/log/hook.log rw,
EOF
```
