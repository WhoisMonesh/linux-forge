```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/bill.conf
[realms]
  BILL.INTERNAL = {
    kdc = kdc.bill.internal
  }
EOF
```
