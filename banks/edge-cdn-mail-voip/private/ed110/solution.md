```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-hook.conf
namespace hook {
  prefix = hook/
  mailbox Sent { auto = subscribe }
}
EOF
```
