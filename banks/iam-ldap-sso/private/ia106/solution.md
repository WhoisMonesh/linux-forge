```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/gql.conf
[realms]
  GQL.INTERNAL = {
    kdc = kdc.gql.internal
  }
EOF
```
