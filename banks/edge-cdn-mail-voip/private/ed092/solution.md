```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-docs.conf
namespace docs {
  prefix = docs/
  mailbox Sent { auto = subscribe }
}
EOF
```
