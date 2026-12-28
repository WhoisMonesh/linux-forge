```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/db.conf
[realms]
  DB.INTERNAL = {
    kdc = kdc.db.internal
  }
EOF
```
