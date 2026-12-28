```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/idx.conf
[realms]
  IDX.INTERNAL = {
    kdc = kdc.idx.internal
  }
EOF
```
