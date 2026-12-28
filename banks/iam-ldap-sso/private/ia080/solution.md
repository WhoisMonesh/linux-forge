```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cdn.conf
[realms]
  CDN.INTERNAL = {
    kdc = kdc.cdn.internal
  }
EOF
```
