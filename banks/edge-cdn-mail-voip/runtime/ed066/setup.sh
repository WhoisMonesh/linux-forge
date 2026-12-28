#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-api.conf
# Production configuration: 90-api.conf (dovecot-mailbox-config-api-d | ed066)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED066 {
  prefix = api/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed066)
EOF
