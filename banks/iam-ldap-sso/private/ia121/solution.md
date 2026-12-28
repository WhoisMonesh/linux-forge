```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/mail.conf
[realms]
  MAIL.INTERNAL = {
    kdc = kdc.mail.internal
  }
EOF
```
