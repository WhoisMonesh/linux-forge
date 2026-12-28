#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-exp.conf
# Production configuration: 90-exp.conf (dovecot-mailbox-config-exp-d | ed096)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED096 {
  prefix = exp/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed096)
EOF
