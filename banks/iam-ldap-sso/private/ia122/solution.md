```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/map.conf
[realms]
  MAP.INTERNAL = {
    kdc = kdc.map.internal
  }
EOF
```
