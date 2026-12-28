```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-auth.conf
namespace auth {
  prefix = auth/
  mailbox Sent { auto = subscribe }
}
EOF
```
