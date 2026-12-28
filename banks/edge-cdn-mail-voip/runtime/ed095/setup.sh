#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-evt.conf
# Production configuration: 90-evt.conf (dovecot-mailbox-config-evt-d | ed095)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED095 {
  prefix = evt/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed095)
EOF
