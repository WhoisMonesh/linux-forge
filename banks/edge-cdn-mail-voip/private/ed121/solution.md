```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-mail.conf
namespace mail {
  prefix = mail/
  mailbox Sent { auto = subscribe }
}
EOF
```
