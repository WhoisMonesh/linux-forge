#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-ing.conf
# Production configuration: 90-ing.conf (dovecot-mailbox-config-ing-d | ed115)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED115 {
  prefix = ing/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed115)
EOF
