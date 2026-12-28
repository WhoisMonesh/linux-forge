```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/fin.conf
[realms]
  FIN.INTERNAL = {
    kdc = kdc.fin.internal
  }
EOF
```
