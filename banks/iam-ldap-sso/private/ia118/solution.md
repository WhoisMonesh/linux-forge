```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/key.conf
[realms]
  KEY.INTERNAL = {
    kdc = kdc.key.internal
  }
EOF
```
