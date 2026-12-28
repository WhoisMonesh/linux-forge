#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cache.conf
# Production configuration: 90-cache.conf (dovecot-mailbox-config-cache | ed077)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED077 {
  prefix = cache/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed077)
EOF
