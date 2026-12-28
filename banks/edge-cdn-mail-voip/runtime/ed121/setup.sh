#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-mail.conf
# Production configuration: 90-mail.conf (dovecot-mailbox-config-mail- | ed121)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED121 {
  prefix = mail/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed121)
EOF
