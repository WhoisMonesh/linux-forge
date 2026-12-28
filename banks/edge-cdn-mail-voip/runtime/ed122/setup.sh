#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-map.conf
# Production configuration: 90-map.conf (dovecot-mailbox-config-map-d | ed122)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED122 {
  prefix = map/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed122)
EOF
