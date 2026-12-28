```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/arch
# AppArmor profile for arch
/usr/local/bin/arch rix,
/var/log/arch.log rw,
EOF
```
