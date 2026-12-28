```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/chat.conf
[realms]
  CHAT.INTERNAL = {
    kdc = kdc.chat.internal
  }
EOF
```
