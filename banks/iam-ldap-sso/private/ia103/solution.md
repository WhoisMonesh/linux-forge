```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/fw.conf
[realms]
  FW.INTERNAL = {
    kdc = kdc.fw.internal
  }
EOF
```
