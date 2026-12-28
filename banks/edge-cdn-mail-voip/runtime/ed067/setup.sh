#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-app.conf
# Production configuration: 90-app.conf (dovecot-mailbox-config-app-d | ed067)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED067 {
  prefix = app/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed067)
EOF
