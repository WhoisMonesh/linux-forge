#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-hr.conf
# Production configuration: 90-hr.conf (dovecot-mailbox-config-hr-do | ed111)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED111 {
  prefix = hr/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed111)
EOF
