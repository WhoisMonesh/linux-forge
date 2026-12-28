```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cache.conf
[realms]
  CACHE.INTERNAL = {
    kdc = kdc.cache.internal
  }
EOF
```
