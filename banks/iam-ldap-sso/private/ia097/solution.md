```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/fed.conf
[realms]
  FED.INTERNAL = {
    kdc = kdc.fed.internal
  }
EOF
```
