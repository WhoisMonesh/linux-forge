```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/blob.conf
[realms]
  BLOB.INTERNAL = {
    kdc = kdc.blob.internal
  }
EOF
```
