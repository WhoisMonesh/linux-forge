```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-meta.conf
namespace meta {
  prefix = meta/
  mailbox Sent { auto = subscribe }
}
EOF
```
