#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-log.conf
# Production configuration: 90-log.conf (dovecot-mailbox-config-log-d | ed120)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED120 {
  prefix = log/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed120)
EOF
