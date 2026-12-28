```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-etl.conf
namespace etl {
  prefix = etl/
  mailbox Sent { auto = subscribe }
}
EOF
```
