```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-ha.conf
namespace ha {
  prefix = ha/
  mailbox Sent { auto = subscribe }
}
EOF
```
