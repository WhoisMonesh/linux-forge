```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/file.conf
[realms]
  FILE.INTERNAL = {
    kdc = kdc.file.internal
  }
EOF
```
