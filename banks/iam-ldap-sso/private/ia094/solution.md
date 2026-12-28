```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/etl.conf
[realms]
  ETL.INTERNAL = {
    kdc = kdc.etl.internal
  }
EOF
```
