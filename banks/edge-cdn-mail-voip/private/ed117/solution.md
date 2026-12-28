```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-job.conf
namespace job {
  prefix = job/
  mailbox Sent { auto = subscribe }
}
EOF
```
