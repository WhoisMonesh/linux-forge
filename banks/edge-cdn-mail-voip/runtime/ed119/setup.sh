#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-kiosk.conf
# Production configuration: 90-kiosk.conf (dovecot-mailbox-config-kiosk | ed119)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED119 {
  prefix = kiosk/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed119)
EOF
