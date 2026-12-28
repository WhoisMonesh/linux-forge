```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-exp.conf
namespace exp {
  prefix = exp/
  mailbox Sent { auto = subscribe }
}
EOF
```
