```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/core.conf
[realms]
  CORE.INTERNAL = {
    kdc = kdc.core.internal
  }
EOF
```
