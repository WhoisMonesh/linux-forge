```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/arch.conf
[realms]
  ARCH.INTERNAL = {
    kdc = kdc.arch.internal
  }
EOF
```
