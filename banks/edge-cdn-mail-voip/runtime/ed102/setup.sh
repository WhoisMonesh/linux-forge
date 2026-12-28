#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-form.conf
# Production configuration: 90-form.conf (dovecot-mailbox-config-form- | ed102)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED102 {
  prefix = form/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed102)
EOF
