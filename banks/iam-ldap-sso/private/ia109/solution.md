```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/ha.conf
[realms]
  HA.INTERNAL = {
    kdc = kdc.ha.internal
  }
EOF
```
