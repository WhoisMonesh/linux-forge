```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-batch.conf
namespace batch {
  prefix = batch/
  mailbox Sent { auto = subscribe }
}
EOF
```
