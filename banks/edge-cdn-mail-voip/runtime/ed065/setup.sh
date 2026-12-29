#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-alert.conf
# Production configuration: 90-alert.conf (dovecot-mailbox-config-alert | ed065)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = alert/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed065)
EOF
