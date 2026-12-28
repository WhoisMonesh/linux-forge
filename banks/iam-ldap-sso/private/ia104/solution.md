```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/geo.conf
[realms]
  GEO.INTERNAL = {
    kdc = kdc.geo.internal
  }
EOF
```
