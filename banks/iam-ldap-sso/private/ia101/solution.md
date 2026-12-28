```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/flow.conf
[realms]
  FLOW.INTERNAL = {
    kdc = kdc.flow.internal
  }
EOF
```
