```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/data.conf
[realms]
  DATA.INTERNAL = {
    kdc = kdc.data.internal
  }
EOF
```
