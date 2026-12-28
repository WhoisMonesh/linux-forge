```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cache.conf
namespace cache {
  prefix = cache/
  mailbox Sent { auto = subscribe }
}
EOF
```
