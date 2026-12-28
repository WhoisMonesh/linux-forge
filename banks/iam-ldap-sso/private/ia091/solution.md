```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/dns.conf
[realms]
  DNS.INTERNAL = {
    kdc = kdc.dns.internal
  }
EOF
```
