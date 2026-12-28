#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-auth.conf
# Production configuration: 90-auth.conf (dovecot-mailbox-config-auth- | ed069)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED069 {
  prefix = auth/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed069)
EOF
