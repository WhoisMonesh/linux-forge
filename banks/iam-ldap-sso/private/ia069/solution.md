```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/auth.conf
[realms]
  AUTH.INTERNAL = {
    kdc = kdc.auth.internal
  }
EOF
```
