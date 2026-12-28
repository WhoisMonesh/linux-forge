```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/img.conf
[realms]
  IMG.INTERNAL = {
    kdc = kdc.img.internal
  }
EOF
```
