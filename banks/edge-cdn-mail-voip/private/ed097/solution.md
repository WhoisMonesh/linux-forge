```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-fed.conf
namespace fed {
  prefix = fed/
  mailbox Sent { auto = subscribe }
}
EOF
```
