#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-edge.conf
# Production configuration: 90-edge.conf (dovecot-mailbox-config-edge- | ed093)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED093 {
  prefix = edge/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed093)
EOF
