```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-data.conf
namespace data {
  prefix = data/
  mailbox Sent { auto = subscribe }
}
EOF
```
