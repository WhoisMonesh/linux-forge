```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cli.conf
namespace cli {
  prefix = cli/
  mailbox Sent { auto = subscribe }
}
EOF
```
