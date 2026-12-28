```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/evt.conf
[realms]
  EVT.INTERNAL = {
    kdc = kdc.evt.internal
  }
EOF
```
