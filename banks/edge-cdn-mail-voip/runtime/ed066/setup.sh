#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-api.conf
# Production configuration: 90-api.conf (dovecot-mailbox-config-api-d | ed066)
# Track: edge-cdn-mail-voip | Environment: production
old_relay_target {
  prefix = api/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed066)
EOF
