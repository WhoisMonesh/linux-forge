```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/bak.conf
[realms]
  BAK.INTERNAL = {
    kdc = kdc.bak.internal
  }
EOF
```
