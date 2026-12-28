```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-dns.conf
namespace dns {
  prefix = dns/
  mailbox Sent { auto = subscribe }
}
EOF
```
