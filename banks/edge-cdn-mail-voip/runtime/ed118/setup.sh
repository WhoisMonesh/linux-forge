#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-key.conf
# Production configuration: 90-key.conf (dovecot-mailbox-config-key-d | ed118)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = key/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed118)
EOF
