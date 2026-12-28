#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-db.conf
# Production configuration: 90-db.conf (dovecot-mailbox-config-db-do | ed090)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED090 {
  prefix = db/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed090)
EOF
