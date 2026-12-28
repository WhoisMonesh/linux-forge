```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-chat.conf
namespace chat {
  prefix = chat/
  mailbox Sent { auto = subscribe }
}
EOF
```
