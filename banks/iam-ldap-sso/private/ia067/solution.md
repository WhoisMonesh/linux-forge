```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/app.conf
[realms]
  APP.INTERNAL = {
    kdc = kdc.app.internal
  }
EOF
```
