```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/edge.conf
[realms]
  EDGE.INTERNAL = {
    kdc = kdc.edge.internal
  }
EOF
```
