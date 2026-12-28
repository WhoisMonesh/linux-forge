```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/api.conf
[realms]
  API.INTERNAL = {
    kdc = kdc.api.internal
  }
EOF
```
