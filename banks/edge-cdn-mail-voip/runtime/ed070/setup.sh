#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-auto.conf
# Production configuration: 90-auto.conf (dovecot-mailbox-config-auto- | ed070)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED070 {
  prefix = auto/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed070)
EOF
