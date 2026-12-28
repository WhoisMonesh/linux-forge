```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/hook.conf
[realms]
  HOOK.INTERNAL = {
    kdc = kdc.hook.internal
  }
EOF
```
