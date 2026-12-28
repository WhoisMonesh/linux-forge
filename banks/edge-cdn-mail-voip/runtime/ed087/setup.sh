#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-crm.conf
# Production configuration: 90-crm.conf (dovecot-mailbox-config-crm-d | ed087)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED087 {
  prefix = crm/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed087)
EOF
