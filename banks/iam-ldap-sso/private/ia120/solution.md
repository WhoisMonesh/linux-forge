```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/log.conf
[realms]
  LOG.INTERNAL = {
    kdc = kdc.log.internal
  }
EOF
```
