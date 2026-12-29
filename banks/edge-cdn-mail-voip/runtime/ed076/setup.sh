#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-bus.conf
# Production configuration: 90-bus.conf (dovecot-mailbox-config-bus-d | ed076)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = bus/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed076)
EOF
