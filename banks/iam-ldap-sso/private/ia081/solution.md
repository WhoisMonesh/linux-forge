```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cert.conf
[realms]
  CERT.INTERNAL = {
    kdc = kdc.cert.internal
  }
EOF
```
