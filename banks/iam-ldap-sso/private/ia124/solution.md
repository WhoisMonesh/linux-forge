```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/meta.conf
[realms]
  META.INTERNAL = {
    kdc = kdc.meta.internal
  }
EOF
```
