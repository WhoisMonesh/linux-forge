```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/flag.conf
[realms]
  FLAG.INTERNAL = {
    kdc = kdc.flag.internal
  }
EOF
```
