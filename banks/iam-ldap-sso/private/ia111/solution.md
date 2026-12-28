```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/hr.conf
[realms]
  HR.INTERNAL = {
    kdc = kdc.hr.internal
  }
EOF
```
