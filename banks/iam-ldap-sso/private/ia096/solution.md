```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/exp.conf
[realms]
  EXP.INTERNAL = {
    kdc = kdc.exp.internal
  }
EOF
```
