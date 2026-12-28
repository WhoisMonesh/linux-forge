```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/calc.conf
[realms]
  CALC.INTERNAL = {
    kdc = kdc.calc.internal
  }
EOF
```
