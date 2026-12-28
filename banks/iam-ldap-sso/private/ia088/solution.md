```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cron.conf
[realms]
  CRON.INTERNAL = {
    kdc = kdc.cron.internal
  }
EOF
```
