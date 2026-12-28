```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/form.conf
[realms]
  FORM.INTERNAL = {
    kdc = kdc.form.internal
  }
EOF
```
