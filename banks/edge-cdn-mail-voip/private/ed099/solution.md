```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-fin.conf
namespace fin {
  prefix = fin/
  mailbox Sent { auto = subscribe }
}
EOF
```
