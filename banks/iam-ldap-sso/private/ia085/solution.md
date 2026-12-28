```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cms.conf
[realms]
  CMS.INTERNAL = {
    kdc = kdc.cms.internal
  }
EOF
```
