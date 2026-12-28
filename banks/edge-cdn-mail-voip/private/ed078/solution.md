```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-calc.conf
namespace calc {
  prefix = calc/
  mailbox Sent { auto = subscribe }
}
EOF
```
