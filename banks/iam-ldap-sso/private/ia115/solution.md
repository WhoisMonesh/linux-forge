```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/ing.conf
[realms]
  ING.INTERNAL = {
    kdc = kdc.ing.internal
  }
EOF
```
