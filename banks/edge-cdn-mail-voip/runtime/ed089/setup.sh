#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-data.conf
# Production configuration: 90-data.conf (dovecot-mailbox-config-data- | ed089)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED089 {
  prefix = data/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed089)
EOF
