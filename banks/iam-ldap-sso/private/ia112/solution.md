```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/iam.conf
[realms]
  IAM.INTERNAL = {
    kdc = kdc.iam.internal
  }
EOF
```
