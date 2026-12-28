```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/crm.conf
[realms]
  CRM.INTERNAL = {
    kdc = kdc.crm.internal
  }
EOF
```
