```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-bak.conf
namespace bak {
  prefix = bak/
  mailbox Sent { auto = subscribe }
}
EOF
```
