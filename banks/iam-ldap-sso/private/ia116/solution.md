```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/inv.conf
[realms]
  INV.INTERNAL = {
    kdc = kdc.inv.internal
  }
EOF
```
