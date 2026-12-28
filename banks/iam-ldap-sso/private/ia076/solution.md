```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/bus.conf
[realms]
  BUS.INTERNAL = {
    kdc = kdc.bus.internal
  }
EOF
```
