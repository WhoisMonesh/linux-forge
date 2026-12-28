```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/grpc.conf
[realms]
  GRPC.INTERNAL = {
    kdc = kdc.grpc.internal
  }
EOF
```
