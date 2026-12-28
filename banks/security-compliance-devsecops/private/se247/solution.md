```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/mesh
# AppArmor profile for mesh
/usr/local/bin/mesh rix,
/var/log/mesh.log rw,
EOF
```
