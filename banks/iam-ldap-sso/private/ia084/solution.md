```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cli.conf
[realms]
  CLI.INTERNAL = {
    kdc = kdc.cli.internal
  }
EOF
```
