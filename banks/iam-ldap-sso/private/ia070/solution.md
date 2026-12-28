```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/auto.conf
[realms]
  AUTO.INTERNAL = {
    kdc = kdc.auto.internal
  }
EOF
```
