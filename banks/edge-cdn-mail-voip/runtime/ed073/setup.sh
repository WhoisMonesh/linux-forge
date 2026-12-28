#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-bill.conf
# Production configuration: 90-bill.conf (dovecot-mailbox-config-bill- | ed073)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED073 {
  prefix = bill/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed073)
EOF
