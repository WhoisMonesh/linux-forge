#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-gw.conf
# Production configuration: 90-gw.conf (dovecot-mailbox-config-gw-do | ed108)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED108 {
  prefix = gw/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed108)
EOF
