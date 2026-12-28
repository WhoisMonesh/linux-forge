```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/docs.conf
[realms]
  DOCS.INTERNAL = {
    kdc = kdc.docs.internal
  }
EOF
```
