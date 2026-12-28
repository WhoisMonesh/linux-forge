```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-acct.conf
namespace acct {
  prefix = acct/
  mailbox Sent { auto = subscribe }
}
EOF
```
