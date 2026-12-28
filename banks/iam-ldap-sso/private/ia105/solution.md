```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/git.conf
[realms]
  GIT.INTERNAL = {
    kdc = kdc.git.internal
  }
EOF
```
