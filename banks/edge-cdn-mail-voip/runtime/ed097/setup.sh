#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-fed.conf
# Production configuration: 90-fed.conf (dovecot-mailbox-config-fed-d | ed097)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED097 {
  prefix = fed/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed097)
EOF
