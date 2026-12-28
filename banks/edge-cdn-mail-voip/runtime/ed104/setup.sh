#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-geo.conf
# Production configuration: 90-geo.conf (dovecot-mailbox-config-geo-d | ed104)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED104 {
  prefix = geo/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed104)
EOF
