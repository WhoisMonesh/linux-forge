#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-ha.conf
# Production configuration: 90-ha.conf (dovecot-mailbox-config-ha-do | ed109)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED109 {
  prefix = ha/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed109)
EOF
