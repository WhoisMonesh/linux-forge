#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-core.conf
# Production configuration: 90-core.conf (dovecot-mailbox-config-core- | ed086)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED086 {
  prefix = core/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed086)
EOF
