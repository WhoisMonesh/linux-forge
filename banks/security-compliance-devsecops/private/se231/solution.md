```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/grpc
# AppArmor profile for grpc
/usr/local/bin/grpc rix,
/var/log/grpc.log rw,
EOF
```
