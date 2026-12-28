```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/alert.conf
[realms]
  ALERT.INTERNAL = {
    kdc = kdc.alert.internal
  }
EOF
```
