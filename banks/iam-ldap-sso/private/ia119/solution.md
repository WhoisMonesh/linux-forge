```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/kiosk.conf
[realms]
  KIOSK.INTERNAL = {
    kdc = kdc.kiosk.internal
  }
EOF
```
