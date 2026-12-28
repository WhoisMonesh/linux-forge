```bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/kiosk.conf
[domain/kiosk.internal]
id_provider = ldap
auth_provider = krb5
EOF
chmod 0600 /etc/sssd/conf.d/kiosk.conf
```
