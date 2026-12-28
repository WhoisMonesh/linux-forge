#!/usr/bin/env bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-inv.conf
# Production configuration: 90-inv.conf (dovecot-mailbox-config-inv-d | ed116)
# Track: edge-cdn-mail-voip | Environment: production
LEGACY_DRIFT_ED116 {
  prefix = inv/
  mailbox Sent { auto = subscribe }
}
# End of managed configuration (ed116)
EOF
