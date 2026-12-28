```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-flow.conf
namespace flow {
  prefix = flow/
  mailbox Sent { auto = subscribe }
}
EOF
```
