```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/iam
# AppArmor profile for iam
/usr/local/bin/iam rix,
/var/log/iam.log rw,
EOF
```
