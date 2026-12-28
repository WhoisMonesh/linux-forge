#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-docs.conf
# Production configuration: 90-docs.conf (dovecot-mailbox-config-docs- | ed092)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED092 {
  prefix = docs/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed092)
EOF
