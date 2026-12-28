```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/adm.conf
[realms]
  ADM.INTERNAL = {
    kdc = kdc.adm.internal
  }
EOF
```
