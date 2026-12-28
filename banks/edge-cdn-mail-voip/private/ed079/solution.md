```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cart.conf
namespace cart {
  prefix = cart/
  mailbox Sent { auto = subscribe }
}
EOF
```
