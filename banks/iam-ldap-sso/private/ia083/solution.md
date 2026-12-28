```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/ci.conf
[realms]
  CI.INTERNAL = {
    kdc = kdc.ci.internal
  }
EOF
```
