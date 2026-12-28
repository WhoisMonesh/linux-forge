```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/boot.conf
[realms]
  BOOT.INTERNAL = {
    kdc = kdc.boot.internal
  }
EOF
```
