#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-flag.conf
# Production configuration: 90-flag.conf (dovecot-mailbox-config-flag- | ed100)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = flag/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed100)
EOF
