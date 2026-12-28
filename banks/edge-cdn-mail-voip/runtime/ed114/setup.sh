#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-img.conf
# Production configuration: 90-img.conf (dovecot-mailbox-config-img-d | ed114)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED114 {
  prefix = img/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed114)
EOF
