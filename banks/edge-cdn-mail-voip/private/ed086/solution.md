```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-core.conf
namespace core {
  prefix = core/
  mailbox Sent { auto = subscribe }
}
EOF
```
