#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-bak.conf
# Production configuration: 90-bak.conf (dovecot-mailbox-config-bak-d | ed071)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED071 {
  prefix = bak/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed071)
EOF
