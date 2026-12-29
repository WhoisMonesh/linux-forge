#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-fin.conf
# Production configuration: 90-fin.conf (dovecot-mailbox-config-fin-d | ed099)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = fin/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed099)
EOF
