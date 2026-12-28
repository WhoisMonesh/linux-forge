```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-arch.conf
namespace arch {
  prefix = arch/
  mailbox Sent { auto = subscribe }
}
EOF
```
