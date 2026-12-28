```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/gql
# AppArmor profile for gql
/usr/local/bin/gql rix,
/var/log/gql.log rw,
EOF
```
