```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/batch.conf
[realms]
  BATCH.INTERNAL = {
    kdc = kdc.batch.internal
  }
EOF
```
