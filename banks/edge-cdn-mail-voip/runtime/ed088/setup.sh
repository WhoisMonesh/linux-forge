#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cron.conf
# Production configuration: 90-cron.conf (dovecot-mailbox-config-cron- | ed088)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED088 {
  prefix = cron/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed088)
EOF
