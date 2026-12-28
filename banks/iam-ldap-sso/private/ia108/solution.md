```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/gw.conf
[realms]
  GW.INTERNAL = {
    kdc = kdc.gw.internal
  }
EOF
```
