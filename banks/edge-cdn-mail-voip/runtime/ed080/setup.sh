#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cdn.conf
# Production configuration: 90-cdn.conf (dovecot-mailbox-config-cdn-d | ed080)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED080 {
  prefix = cdn/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed080)
EOF
